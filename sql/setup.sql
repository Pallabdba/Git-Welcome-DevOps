-- PulseNote — Supabase Database Setup
-- Run this in Supabase SQL Editor (supabase.com -> SQL Editor)
-- Takes about 30 seconds to complete

-- 1. PATIENTS TABLE
CREATE TABLE IF NOT EXISTS patients (
  id          BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  mobile      TEXT UNIQUE NOT NULL,
  name        TEXT,
  age         TEXT,
  gender      TEXT,
  blood_group TEXT,
  email       TEXT,
  created_at  TIMESTAMPTZ DEFAULT NOW(),
  updated_at  TIMESTAMPTZ DEFAULT NOW()
);

-- 2. PRESCRIPTIONS TABLE
CREATE TABLE IF NOT EXISTS prescriptions (
  id             BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  patient_mobile TEXT NOT NULL REFERENCES patients(mobile) ON DELETE CASCADE,
  doctor_name    TEXT,
  clinic_name    TEXT,
  medicines      JSONB DEFAULT '[]',
  advice         TEXT,
  follow_up      TEXT,
  language       TEXT DEFAULT 'Hindi',
  explanations   JSONB,
  raw_input      TEXT,
  created_at     TIMESTAMPTZ DEFAULT NOW()
);

-- 3. DOCTORS TABLE (for future multi-doctor auth)
CREATE TABLE IF NOT EXISTS doctors (
  id          UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  name        TEXT NOT NULL,
  email       TEXT UNIQUE,
  clinic_name TEXT,
  plan        TEXT DEFAULT 'free',
  rx_count    INT DEFAULT 0,
  created_at  TIMESTAMPTZ DEFAULT NOW()
);

-- 4. INDEXES for fast lookups
CREATE INDEX IF NOT EXISTS idx_prescriptions_mobile ON prescriptions(patient_mobile);
CREATE INDEX IF NOT EXISTS idx_prescriptions_created ON prescriptions(created_at DESC);
CREATE INDEX IF NOT EXISTS idx_patients_mobile ON patients(mobile);

-- 5. ROW LEVEL SECURITY (enable after adding auth)
-- ALTER TABLE patients ENABLE ROW LEVEL SECURITY;
-- ALTER TABLE prescriptions ENABLE ROW LEVEL SECURITY;

-- 6. SAMPLE DATA (optional — remove in production)
INSERT INTO patients (mobile, name, age, gender) VALUES
  ('+91 98765 43210', 'Rahul Kumar', '42', 'Male'),
  ('+91 91234 56789', 'Priya Sharma', '35', 'Female'),
  ('+91 87654 32109', 'Mohammed Yusuf', '58', 'Male')
ON CONFLICT (mobile) DO NOTHING;

-- Done! Your PulseNote database is ready.
-- Next: Go to Settings > API in Supabase and copy your Project URL and anon key.
