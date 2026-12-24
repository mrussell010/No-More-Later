-- Read-only portfolio examples written for the recovered No More Later schema.
-- Not original application source. Do not run with real customer identifiers unless authorized.
-- The UUID below is deliberately fictional. No data is created, changed, or deleted.
-- In a real support workflow, use a scoped, authorized connection and bind the user
-- identifier as a parameter; do not bypass RLS or share raw query results publicly.

-- 1. Check recorded task status and verification state without retrieving photos,
-- task descriptions, AI reasoning or personal information.
SELECT id, status, deadline, ai_verified, ai_verified_at
FROM public.commitments
WHERE user_id = '00000000-0000-0000-0000-000000000001'::uuid
ORDER BY deadline DESC
LIMIT 20;

-- 2. Identify sessions with no recorded end time.
-- This indicates a database record remains open; it does not prove the device is locked.
SELECT id, started_at, trigger_type
FROM public.block_sessions
WHERE user_id = '00000000-0000-0000-0000-000000000001'::uuid
  AND ended_at IS NULL
ORDER BY started_at DESC
LIMIT 20;

-- 3. Compare recurring schedule state and associated task state.
-- A LEFT JOIN retains schedules that do not yet have an associated task record.
SELECT r.id AS routine_id,
       r.status AS routine_status,
       r.timezone,
       c.status AS task_status,
       c.scheduled_date
FROM public.recurring_schedules AS r
LEFT JOIN public.commitments AS c
  ON c.recurring_schedule_id = r.id
 AND c.user_id = r.user_id
WHERE r.user_id = '00000000-0000-0000-0000-000000000001'::uuid
ORDER BY c.scheduled_date DESC NULLS LAST
LIMIT 20;
