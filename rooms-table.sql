-- ==========================================
-- ROOMS TABLE - Live Session Rooms
-- ==========================================
-- Bu SQL ni Supabase Dashboard > SQL Editor da run qiling

-- Create rooms table in public schema
CREATE TABLE IF NOT EXISTS public.rooms (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  name text NOT NULL,
  public boolean NOT NULL DEFAULT false,
  created_at timestamptz NOT NULL DEFAULT now()
);

-- Optional: add a simple index on name for faster lookups
CREATE INDEX IF NOT EXISTS idx_rooms_name ON public.rooms (name);

-- Insert a sample row
INSERT INTO public.rooms (name, public)
VALUES ('Supabase Fan Club', true)
ON CONFLICT DO NOTHING;

-- ==========================================
-- ROW LEVEL SECURITY
-- ==========================================
ALTER TABLE public.rooms ENABLE ROW LEVEL SECURITY;

-- Public policies
CREATE POLICY "Public read rooms" ON public.rooms FOR SELECT USING (true);
CREATE POLICY "Public insert rooms" ON public.rooms FOR INSERT WITH CHECK (true);
CREATE POLICY "Public update rooms" ON public.rooms FOR UPDATE USING (true);
CREATE POLICY "Public delete rooms" ON public.rooms FOR DELETE USING (true);

-- ==========================================
-- REALTIME
-- ==========================================
-- Supabase Dashboard > Database > Replication
-- rooms jadvalini enable qiling

