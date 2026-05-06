-- Run this script in the Supabase SQL Editor to create the registrations table

CREATE TABLE IF NOT EXISTS registrations (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  
  -- Personal Info
  full_name TEXT NOT NULL,
  dob DATE NOT NULL,
  gender TEXT NOT NULL,
  email TEXT NOT NULL UNIQUE,
  phone TEXT NOT NULL,
  profile_photo TEXT,
  
  -- Education
  education_level TEXT NOT NULL,
  college_name TEXT NOT NULL,
  degree TEXT NOT NULL,
  department TEXT NOT NULL,
  year_of_study TEXT,
  graduation_year TEXT NOT NULL,
  
  -- Interests
  area_of_interest TEXT[] NOT NULL,
  
  -- Address
  country TEXT NOT NULL,
  state TEXT NOT NULL,
  city TEXT NOT NULL,
  address TEXT NOT NULL,
  pincode TEXT NOT NULL,
  
  -- Documents (URLs)
  resume TEXT,
  id_proof TEXT,
  college_id TEXT,
  
  -- Payment
  course_fee NUMERIC NOT NULL DEFAULT 499.00,
  coupon_code TEXT,
  payment_method TEXT NOT NULL,
  payment_status TEXT NOT NULL DEFAULT 'success',
  razorpay_order_id TEXT,
  razorpay_payment_id TEXT,
  
  -- Declaration
  agreed_to_terms BOOLEAN NOT NULL DEFAULT FALSE,
  confirmed_details BOOLEAN NOT NULL DEFAULT TRUE,
  
  -- System
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- Optional: Create a trigger to auto-update the updated_at column
CREATE OR REPLACE FUNCTION update_modified_column()
RETURNS TRIGGER AS $$
BEGIN
   NEW.updated_at = NOW();
   RETURN NEW;
END;
$$ language 'plpgsql';

CREATE TRIGGER update_registrations_modtime
BEFORE UPDATE ON registrations
FOR EACH ROW
EXECUTE FUNCTION update_modified_column();
