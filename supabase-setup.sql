-- 독서기록장 Supabase 설정 (SQL Editor에서 전체 실행)

DROP TABLE IF EXISTS books;

CREATE TABLE books (
  id BIGSERIAL PRIMARY KEY,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  title TEXT NOT NULL,
  author TEXT NOT NULL,
  rating INTEGER NOT NULL,
  comment TEXT,
  CONSTRAINT rating_range CHECK (rating >= 1 AND rating <= 5)
);

-- ★ 중요: API 역할(anon)에 테이블 접근 권한 부여
GRANT USAGE ON SCHEMA public TO anon, authenticated;
GRANT SELECT, INSERT, UPDATE, DELETE ON books TO anon, authenticated;
GRANT USAGE, SELECT ON SEQUENCE books_id_seq TO anon, authenticated;

-- RLS 활성화
ALTER TABLE books ENABLE ROW LEVEL SECURITY;

-- 정책 설정
CREATE POLICY "Everyone can view books"
  ON books FOR SELECT TO anon, authenticated USING (true);

CREATE POLICY "Everyone can insert books"
  ON books FOR INSERT TO anon, authenticated WITH CHECK (true);

CREATE POLICY "Everyone can delete books"
  ON books FOR DELETE TO anon, authenticated USING (true);

CREATE POLICY "Everyone can update books"
  ON books FOR UPDATE TO anon, authenticated
  USING (true) WITH CHECK (true);
