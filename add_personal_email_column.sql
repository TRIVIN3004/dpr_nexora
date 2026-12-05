-- ============================================================================
-- NEXORA DPR PORTAL — SUPABASE SCHEMA MIGRATION: ADD PERSONAL EMAIL COLUMN
-- Run this script in your Supabase SQL Editor (Dashboard > Project > SQL Editor)
-- ============================================================================

-- 1. Add "personalEmail" and "personal_email" columns to public.users table
ALTER TABLE public.users ADD COLUMN IF NOT EXISTS "personalEmail" TEXT;
ALTER TABLE public.users ADD COLUMN IF NOT EXISTS "personal_email" TEXT;

-- 2. Populate real personal emails for all staff members
UPDATE public.users SET "personalEmail" = 'trivintrivin2005@gmail.com', "personal_email" = 'trivintrivin2005@gmail.com' WHERE id = 'EMP-0001';
UPDATE public.users SET "personalEmail" = 'trivintrivin2005@gmail.com', "personal_email" = 'trivintrivin2005@gmail.com' WHERE id = 'EMP-001';
UPDATE public.users SET "personalEmail" = 'aakashrajselvam@gmail.com', "personal_email" = 'aakashrajselvam@gmail.com' WHERE id = 'EMP-002';
UPDATE public.users SET "personalEmail" = 'akshuraj2005@gmail.com', "personal_email" = 'akshuraj2005@gmail.com' WHERE id = 'EMP-004';
UPDATE public.users SET "personalEmail" = 'amirthavarshinitd@gmail.com', "personal_email" = 'amirthavarshinitd@gmail.com' WHERE id = 'EMP-005';
UPDATE public.users SET "personalEmail" = 'pavithraayohan@gmail.com', "personal_email" = 'pavithraayohan@gmail.com' WHERE id = 'EMP-006';
UPDATE public.users SET "personalEmail" = 'ssujitha9307@gmail.com', "personal_email" = 'ssujitha9307@gmail.com' WHERE id = 'EMP-007';
UPDATE public.users SET "personalEmail" = 'sangamithrakesavan8@gmail.com', "personal_email" = 'sangamithrakesavan8@gmail.com' WHERE id = 'EMP-008';
UPDATE public.users SET "personalEmail" = 'sanjayvijay20051512@gmail.com', "personal_email" = 'sanjayvijay20051512@gmail.com' WHERE id = 'EMP-019';
UPDATE public.users SET "personalEmail" = 'vishwakrish2006@gmail.com', "personal_email" = 'vishwakrish2006@gmail.com' WHERE id = 'EMP-020';
UPDATE public.users SET "personalEmail" = 'shakthij162@gmail.com', "personal_email" = 'shakthij162@gmail.com' WHERE id = 'EMP-021';
UPDATE public.users SET "personalEmail" = 'gokulpriyan96@gmail.com', "personal_email" = 'gokulpriyan96@gmail.com' WHERE id = 'EMP-023';
UPDATE public.users SET "personalEmail" = 'sanjayvijay20051512@gmail.com', "personal_email" = 'sanjayvijay20051512@gmail.com' WHERE id = 'EMP-026';
UPDATE public.users SET "personalEmail" = 'sivaranjanisumathi75@gmail.com', "personal_email" = 'sivaranjanisumathi75@gmail.com' WHERE id = 'EMP-028';
UPDATE public.users SET "personalEmail" = 'santho06raj@gmail.com', "personal_email" = 'santho06raj@gmail.com' WHERE id = 'EMP-029';
UPDATE public.users SET "personalEmail" = 'mrohith0089@gmail.com', "personal_email" = 'mrohith0089@gmail.com' WHERE id = 'EMP-030';
UPDATE public.users SET "personalEmail" = 'prishaaraj06@gmail.com', "personal_email" = 'prishaaraj06@gmail.com' WHERE id = 'EMP-031';
UPDATE public.users SET "personalEmail" = 'Srinithikumar112@gmail.com', "personal_email" = 'Srinithikumar112@gmail.com' WHERE id = 'EMP-032';
UPDATE public.users SET "personalEmail" = 'vishnu30426@gmail.com', "personal_email" = 'vishnu30426@gmail.com' WHERE id = 'EMP-034';
UPDATE public.users SET "personalEmail" = 'yani.muizz2008@gmail.com', "personal_email" = 'yani.muizz2008@gmail.com' WHERE id = 'EMP-042';
UPDATE public.users SET "personalEmail" = 'kishoremohan1307@gmail.com', "personal_email" = 'kishoremohan1307@gmail.com' WHERE id = 'EMP-044';
UPDATE public.users SET "personalEmail" = 'ireneclemencia2311@gmail.com', "personal_email" = 'ireneclemencia2311@gmail.com' WHERE id = 'EMP-048';
UPDATE public.users SET "personalEmail" = 'srdharshanraj@gmail.com', "personal_email" = 'srdharshanraj@gmail.com' WHERE id = 'EMP-049';
UPDATE public.users SET "personalEmail" = 'keerthivasan30112005@gmail.com', "personal_email" = 'keerthivasan30112005@gmail.com' WHERE id = 'EMP-050';
UPDATE public.users SET "personalEmail" = 'kiruthikayoganand61205@gmail.com', "personal_email" = 'kiruthikayoganand61205@gmail.com' WHERE id = 'EMP-052';
UPDATE public.users SET "personalEmail" = 'Mubeenabanu2007@gmail.com', "personal_email" = 'Mubeenabanu2007@gmail.com' WHERE id = 'EMP-053';
UPDATE public.users SET "personalEmail" = 'rajsoundar637@gmail.com', "personal_email" = 'rajsoundar637@gmail.com' WHERE id = 'EMP-054';
UPDATE public.users SET "personalEmail" = 'vedhasivasankar.ss@gmail.com', "personal_email" = 'vedhasivasankar.ss@gmail.com' WHERE id = 'EMP-055';
UPDATE public.users SET "personalEmail" = 'priyadharshinipanneerselvam24@gmail.com', "personal_email" = 'priyadharshinipanneerselvam24@gmail.com' WHERE id = 'EMP-056';
UPDATE public.users SET "personalEmail" = 'anukalai1511@gmail.com', "personal_email" = 'anukalai1511@gmail.com' WHERE id = 'EMP-057';
UPDATE public.users SET "personalEmail" = 'yamunashanmugam19122006@gmail.com', "personal_email" = 'yamunashanmugam19122006@gmail.com' WHERE id = 'EMP-058';
UPDATE public.users SET "personalEmail" = 'bharathi.mvbv@gmail.com', "personal_email" = 'bharathi.mvbv@gmail.com' WHERE id = 'EMP-059';
UPDATE public.users SET "personalEmail" = 'kirthirajakumar2230@gmail.com', "personal_email" = 'kirthirajakumar2230@gmail.com' WHERE id = 'EMP-060';
UPDATE public.users SET "personalEmail" = 'samyuktha.sr1509@gmail.com', "personal_email" = 'samyuktha.sr1509@gmail.com' WHERE id = 'EMP-061';
UPDATE public.users SET "personalEmail" = 'nivethashreenivi@gmail.com', "personal_email" = 'nivethashreenivi@gmail.com' WHERE id = 'EMP-062';
UPDATE public.users SET "personalEmail" = 'suryamvs367@gmail.com', "personal_email" = 'suryamvs367@gmail.com' WHERE id = 'EMP-063';
UPDATE public.users SET "personalEmail" = 'dharshankanagaraj09@gmail.com', "personal_email" = 'dharshankanagaraj09@gmail.com' WHERE id = 'EMP-064';
UPDATE public.users SET "personalEmail" = 'joelthambiraj994@gmail.com', "personal_email" = 'joelthambiraj994@gmail.com' WHERE id = 'EMP-065';
UPDATE public.users SET "personalEmail" = 'kanimozhiprakash2006@gmail.com', "personal_email" = 'kanimozhiprakash2006@gmail.com' WHERE id = 'EMP-40';

-- Verify result:
SELECT id, name, email, "personalEmail" FROM public.users ORDER BY id;