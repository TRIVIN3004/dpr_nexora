import { Resend } from 'resend';
import { createClient } from '@supabase/supabase-js';

/**
 * Supabase Database Webhook Handler for `attendance` table (INSERT / UPDATE).
 * Enables automated attendance check-in/out emails for ALL members even from
 * older installed APKs without needing to reinstall the APK.
 */
export default async function handler(req, res) {
  res.setHeader('Access-Control-Allow-Origin', '*');
  res.setHeader('Access-Control-Allow-Methods', 'POST, OPTIONS');
  res.setHeader('Access-Control-Allow-Headers', 'Content-Type, Authorization');

  if (req.method === 'OPTIONS') return res.status(200).end();
  if (req.method !== 'POST') return res.status(405).json({ success: false, error: 'Method not allowed' });

  try {
    const body = typeof req.body === 'string' ? JSON.parse(req.body) : req.body;
    const eventType = body?.type; // 'INSERT' | 'UPDATE'
    const record = body?.record || body;
    const oldRecord = body?.old_record || {};

    if (!record || !record.employeeId) {
      return res.status(400).json({ success: false, error: 'Missing attendance record payload' });
    }

    // Only send for Check-In (INSERT with checkInTime) or Check-Out (UPDATE where checkOutTime was newly added)
    const isCheckIn = eventType === 'INSERT' && Boolean(record.checkInTime);
    const isCheckOut = eventType === 'UPDATE' && Boolean(record.checkOutTime) && !oldRecord?.checkOutTime;

    if (!isCheckIn && !isCheckOut) {
      return res.status(200).json({ success: true, skipped: true, reason: 'Not a new check-in or check-out event' });
    }

    const supabaseUrl = process.env.VITE_SUPABASE_URL || 'https://qwvdyyeyzpqtxqzithso.supabase.co';
    const supabaseKey = process.env.VITE_SUPABASE_PUBLISHABLE_KEY || 'sb_publishable_BpSLx7DlTk4I5weA9fK1Yg_JSvA8tWa';
    const supabase = createClient(supabaseUrl, supabaseKey);

    // Resolve personal email from SYS_CONFIG_EMAILS + users table
    const [configRes, userRes] = await Promise.all([
      supabase.from('attendance_reports').select('filters').eq('id', 'SYS_CONFIG_EMAILS').maybeSingle(),
      supabase.from('users').select('*').eq('id', record.employeeId).maybeSingle()
    ]);

    const emailMap = configRes?.data?.filters || {};
    const dbUser = userRes?.data || {};
    const targetEmail =
      dbUser.personalEmail ||
      dbUser.personal_email ||
      emailMap[record.employeeId] ||
      emailMap[String(record.employeeId).toUpperCase()] ||
      emailMap[String(dbUser.email || '').toLowerCase()] ||
      emailMap[String(record.employeeName || '').toLowerCase().trim()] ||
      dbUser.email;

    if (!targetEmail || !targetEmail.includes('@')) {
      return res.status(200).json({ success: false, error: `No email resolved for ${record.employeeId}` });
    }

    const apiKey = process.env.RESEND_API_KEY || process.env.VITE_RESEND_API_KEY;
    const from = process.env.VITE_RESEND_FROM_EMAIL || process.env.RESEND_FROM_EMAIL || 'Nexora Attendance Alerts <alerts@dpralerts.nexoratechs.xyz>';

    if (!apiKey || !apiKey.startsWith('re_')) {
      return res.status(500).json({ success: false, error: 'RESEND_API_KEY not configured on Vercel' });
    }

    const resend = new Resend(apiKey);
    const subject = isCheckIn
      ? `✅ Attendance Confirmed: ${record.employeeName} (${record.employeeId}) — ${record.date}`
      : `🏁 Workday Completed: ${record.employeeName} (${record.employeeId}) — ${record.date}`;

    const html = isCheckIn
      ? `<div style="font-family:Arial,sans-serif;max-width:540px;margin:0 auto;border:1px solid #e2e8f0;border-radius:12px;overflow:hidden;"><div style="background:#06152F;color:#fff;padding:20px;"><h2 style="margin:0;">Nexora Attendance Confirmed</h2></div><div style="padding:20px;"><p>Hello <strong>${record.employeeName}</strong>,</p><p>Your check-in on <strong>${record.date}</strong> at <strong>${record.checkInTime}</strong> has been logged in Supabase.</p><p style="font-size:12px;color:#64748b;">Sent to ${targetEmail} • Nexora One</p></div></div>`
      : `<div style="font-family:Arial,sans-serif;max-width:540px;margin:0 auto;border:1px solid #e2e8f0;border-radius:12px;overflow:hidden;"><div style="background:#06152F;color:#fff;padding:20px;"><h2 style="margin:0;">Workday Concluded</h2></div><div style="padding:20px;"><p>Hello <strong>${record.employeeName}</strong>,</p><p>Your check-out on <strong>${record.date}</strong> at <strong>${record.checkOutTime}</strong> (In: ${record.checkInTime}) has been logged in Supabase.</p><p style="font-size:12px;color:#64748b;">Sent to ${targetEmail} • Nexora One</p></div></div>`;

    const { data, error } = await resend.emails.send({
      from,
      to: [targetEmail],
      subject,
      html
    });

    if (error) {
      return res.status(400).json({ success: false, error: error.message });
    }

    return res.status(200).json({ success: true, id: data?.id, to: targetEmail, event: isCheckIn ? 'check_in' : 'check_out' });
  } catch (err) {
    return res.status(500).json({ success: false, error: err.message });
  }
}
