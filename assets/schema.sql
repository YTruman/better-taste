-- ═══════════════════════════════════════════════════════════════
-- Better Taste · preference/1.0 统一表结构（SQLite 定稿 DDL）
-- 配套技能：~/.dsh/skills/better-taste/SKILL.md §四
-- 用法：新产品接入时整体执行本文件；单产品库只建 feedback 相关表。
-- ═══════════════════════════════════════════════════════════════

PRAGMA journal_mode = WAL;

-- ── 显式反馈主表：一人一件一条（upsert 覆盖，保留最新态）──
CREATE TABLE IF NOT EXISTS feedback (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  item_id      TEXT NOT NULL,               -- '{product}:{native_id}'，跨产品主键
  product      TEXT NOT NULL,               -- videobuilder / vibemusic / …
  content_hash TEXT,                        -- sha256，跨产品内容关联与去重
  verdict TEXT NOT NULL CHECK(verdict IN ('up','down','none')),
  score INTEGER CHECK(
    (verdict='up' AND typeof(score)='integer' AND score BETWEEN 60 AND 99)
    OR (verdict IN ('down','none') AND score IS NULL)
  ),
  note_text    TEXT,                        -- 评语：为什么好/坏（few-shot 金料）
  note_tags    TEXT,                        -- JSON 数组：["光影","构图",…]
  implicit_signals TEXT,                    -- JSON 数组：[{signal,at}] 复用/下载/删除
  rater        TEXT NOT NULL DEFAULT 'gates',
  rated_at     TEXT NOT NULL,               -- ISO8601；审美漂移靠它做时间衰减
  created_at   TEXT DEFAULT (datetime('now')),
  updated_at   TEXT,
  UNIQUE (item_id, rater)
);

CREATE INDEX IF NOT EXISTS idx_feed_pool ON feedback (product, verdict, score DESC);
CREATE INDEX IF NOT EXISTS idx_feed_time ON feedback (rated_at DESC);
CREATE INDEX IF NOT EXISTS idx_feed_hash ON feedback (content_hash);

-- ── 对比二选一胜负对（DPO/LoRA 训练口粮）──
CREATE TABLE IF NOT EXISTS feedback_pairs (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  winner_id TEXT NOT NULL,
  loser_id  TEXT NOT NULL,
  product   TEXT,
  rater     TEXT,
  decided_at TEXT
);
CREATE INDEX IF NOT EXISTS idx_pair_recent ON feedback_pairs (decided_at DESC);

-- ── 写入口径（应用层统一走 upsert）──
-- 新点心：   verdict='up',  score=60
-- 拖动调分： verdict='up',  score=:new（60–99）
-- 再点心：   verdict='none', score=NULL
-- 点踩：     verdict='down', score=NULL（互斥：清空心+分）
-- 再点踩：   verdict='none'
-- 评语/标签独立字段，不受 verdict 开关影响（unset 保留）。

-- ── 飞书多维表格（Feishu Base）并行映射，字段对应 ──
-- verdict → 单选(♥心/踩/未评) · score → 数字(60–99)
-- note_text → 多行文本 · note_tags → 多选 · product/rater → 单选
-- item_id → 文本或超链接 · rated_at → 日期时间
-- implicit_signals → 文本(JSON)，webhook 自动化写入
-- 视图：♥高分池(score≥80↓) / 黑名单(verdict=踩) / 待补标注(verdict空且implicit有正信号)
-- 同步：SQLite 为写入口，定时增量 upsert 到飞书；双向以 updated_at 新者为准。
