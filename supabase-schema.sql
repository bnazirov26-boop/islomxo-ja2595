-- ==========================================
-- IELTS 2295 - Supabase Database Schema
-- ==========================================
-- Bu SQL ni Supabase Dashboard > SQL Editor da run qiling

-- 1. USERS TABLE
CREATE TABLE IF NOT EXISTS users (
    id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
    email TEXT UNIQUE,
    name TEXT,
    role TEXT DEFAULT 'user',
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- 2. MATERIALS TABLE
CREATE TABLE IF NOT EXISTS materials (
    id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
    title TEXT NOT NULL,
    category TEXT NOT NULL,
    file_url TEXT,
    uploaded_by TEXT,
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- 3. INVITE_CODES TABLE
CREATE TABLE IF NOT EXISTS invite_codes (
    id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
    code TEXT UNIQUE NOT NULL,
    room_name TEXT,
    created_by TEXT,
    is_used BOOLEAN DEFAULT FALSE,
    used_by TEXT,
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- 4. CHAT_HISTORY TABLE
CREATE TABLE IF NOT EXISTS chat_history (
    id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
    user_email TEXT,
    message TEXT,
    response TEXT,
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- 5. TEST_RESULTS TABLE
CREATE TABLE IF NOT EXISTS test_results (
    id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
    user_email TEXT,
    test_type TEXT,
    score DECIMAL,
    answers JSONB,
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- 6. ROOMS TABLE
CREATE TABLE IF NOT EXISTS public.rooms (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    name TEXT NOT NULL,
    public BOOLEAN NOT NULL DEFAULT false,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- Index for rooms table
CREATE INDEX IF NOT EXISTS idx_rooms_name ON public.rooms (name);

-- ==========================================
-- ROW LEVEL SECURITY
-- ==========================================
ALTER TABLE users ENABLE ROW LEVEL SECURITY;
ALTER TABLE materials ENABLE ROW LEVEL SECURITY;
ALTER TABLE invite_codes ENABLE ROW LEVEL SECURITY;
ALTER TABLE chat_history ENABLE ROW LEVEL SECURITY;
ALTER TABLE test_results ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.rooms ENABLE ROW LEVEL SECURITY;

-- Public read for all tables
CREATE POLICY "Public read users" ON users FOR SELECT USING (true);
CREATE POLICY "Public insert users" ON users FOR INSERT WITH CHECK (true);
CREATE POLICY "Public update users" ON users FOR UPDATE USING (true);

CREATE POLICY "Public read materials" ON materials FOR SELECT USING (true);
CREATE POLICY "Public insert materials" ON materials FOR INSERT WITH CHECK (true);
CREATE POLICY "Public delete materials" ON materials FOR DELETE USING (true);

CREATE POLICY "Public read invite_codes" ON invite_codes FOR SELECT USING (true);
CREATE POLICY "Public insert invite_codes" ON invite_codes FOR INSERT WITH CHECK (true);
CREATE POLICY "Public update invite_codes" ON invite_codes FOR UPDATE USING (true);

CREATE POLICY "Public read chat_history" ON chat_history FOR SELECT USING (true);
CREATE POLICY "Public insert chat_history" ON chat_history FOR INSERT WITH CHECK (true);

CREATE POLICY "Public read test_results" ON test_results FOR SELECT USING (true);
CREATE POLICY "Public insert test_results" ON test_results FOR INSERT WITH CHECK (true);

CREATE POLICY "Public read rooms" ON public.rooms FOR SELECT USING (true);
CREATE POLICY "Public insert rooms" ON public.rooms FOR INSERT WITH CHECK (true);
CREATE POLICY "Public update rooms" ON public.rooms FOR UPDATE USING (true);
CREATE POLICY "Public delete rooms" ON public.rooms FOR DELETE USING (true);

-- ==========================================
-- STORAGE BUCKET
-- ==========================================
-- Supabase Dashboard > Storage > New bucket
-- Nomi: "uploads"
-- Public: Yes

-- ==========================================
-- SAMPLE DATA
-- ==========================================
-- Insert sample room
INSERT INTO public.rooms (name, public)
VALUES ('Supabase Fan Club', true)
ON CONFLICT DO NOTHING;

-- ==========================================
-- REALTIME
-- ==========================================
-- Supabase Dashboard > Database > Replication
-- users, materials, invite_codes, chat_history, rooms - enable realtime
