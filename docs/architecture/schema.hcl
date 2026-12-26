schema "public" {}

table "challenges" {
  schema = schema.public
  column "id" {
    type = bigserial
  }
  column "name" {
    type = text
  }
  column "start_date" {
    type = date
    null = true
  }
  column "duration_days" {
    type    = integer
    default = 200
  }
  column "participant_limit" {
    type    = integer
    default = 5
  }
  column "timezone" {
    type    = text
    default = "Asia/Kolkata"
  }
  column "created_at" {
    type    = timestamptz
    default = sql("now()")
  }
  primary_key {
    columns = [column.id]
  }
  check "challenges_duration_positive" {
    expr = "duration_days > 0"
  }
  check "challenges_limit_positive" {
    expr = "participant_limit > 0"
  }
}

table "users" {
  schema = schema.public
  column "id" {
    type = bigserial
  }
  column "username" {
    type = text
  }
  column "email" {
    type = text
  }
  column "password_hash" {
    type = text
  }
  column "role" {
    type    = text
    default = "participant"
  }
  column "created_at" {
    type    = timestamptz
    default = sql("now()")
  }
  column "updated_at" {
    type    = timestamptz
    default = sql("now()")
  }
  primary_key {
    columns = [column.id]
  }
  check "users_role_valid" {
    expr = "role IN ('admin', 'participant')"
  }
  index "idx_users_username_lower" {
    unique = true
    on {
      expr = "lower(username)"
    }
  }
  index "idx_users_email_lower" {
    unique = true
    on {
      expr = "lower(email)"
    }
  }
}

table "challenge_members" {
  schema = schema.public
  column "challenge_id" {
    type = bigint
  }
  column "user_id" {
    type = bigint
  }
  column "joined_at" {
    type    = timestamptz
    default = sql("now()")
  }
  primary_key {
    columns = [column.challenge_id, column.user_id]
  }
  foreign_key "fk_challenge_members_challenge" {
    columns     = [column.challenge_id]
    ref_columns = [table.challenges.column.id]
    on_delete   = CASCADE
  }
  foreign_key "fk_challenge_members_user" {
    columns     = [column.user_id]
    ref_columns = [table.users.column.id]
    on_delete   = CASCADE
  }
}

table "invitations" {
  schema = schema.public
  column "id" {
    type = bigserial
  }
  column "challenge_id" {
    type = bigint
  }
  column "invited_email" {
    type = text
  }
  column "code_hash" {
    type = text
  }
  column "created_by" {
    type = bigint
    null = true
  }
  column "used_by" {
    type = bigint
    null = true
  }
  column "used_at" {
    type = timestamptz
    null = true
  }
  column "expires_at" {
    type = timestamptz
    null = true
  }
  column "created_at" {
    type    = timestamptz
    default = sql("now()")
  }
  primary_key {
    columns = [column.id]
  }
  foreign_key "fk_invitations_challenge" {
    columns     = [column.challenge_id]
    ref_columns = [table.challenges.column.id]
    on_delete   = CASCADE
  }
  foreign_key "fk_invitations_created_by" {
    columns     = [column.created_by]
    ref_columns = [table.users.column.id]
    on_delete   = SET_NULL
  }
  foreign_key "fk_invitations_used_by" {
    columns     = [column.used_by]
    ref_columns = [table.users.column.id]
    on_delete   = SET_NULL
  }
  index "idx_invitations_code_hash" {
    unique  = true
    columns = [column.code_hash]
  }
  index "idx_invitations_email_lower" {
    on {
      expr = "lower(invited_email)"
    }
  }
}

table "login_sessions" {
  schema = schema.public
  column "id" {
    type = bigserial
  }
  column "user_id" {
    type = bigint
  }
  column "token_hash" {
    type = text
  }
  column "expires_at" {
    type = timestamptz
  }
  column "revoked_at" {
    type = timestamptz
    null = true
  }
  column "created_at" {
    type    = timestamptz
    default = sql("now()")
  }
  primary_key {
    columns = [column.id]
  }
  foreign_key "fk_login_sessions_user" {
    columns     = [column.user_id]
    ref_columns = [table.users.column.id]
    on_delete   = CASCADE
  }
  index "idx_login_sessions_token_hash" {
    unique  = true
    columns = [column.token_hash]
  }
  index "idx_login_sessions_user_id" {
    columns = [column.user_id]
  }
}

table "avatars" {
  schema = schema.public
  column "user_id" {
    type = bigint
  }
  column "content_type" {
    type = text
  }
  column "data" {
    type = bytea
  }
  column "updated_at" {
    type    = timestamptz
    default = sql("now()")
  }
  primary_key {
    columns = [column.user_id]
  }
  foreign_key "fk_avatars_user" {
    columns     = [column.user_id]
    ref_columns = [table.users.column.id]
    on_delete   = CASCADE
  }
  check "avatars_content_type_valid" {
    expr = "content_type IN ('image/jpeg', 'image/png', 'image/webp')"
  }
  check "avatars_max_size" {
    expr = "octet_length(data) <= 1048576"
  }
}

table "subjects" {
  schema = schema.public
  column "id" {
    type = bigserial
  }
  column "user_id" {
    type = bigint
  }
  column "name" {
    type = text
  }
  column "created_at" {
    type    = timestamptz
    default = sql("now()")
  }
  column "updated_at" {
    type    = timestamptz
    default = sql("now()")
  }
  primary_key {
    columns = [column.id]
  }
  foreign_key "fk_subjects_user" {
    columns     = [column.user_id]
    ref_columns = [table.users.column.id]
    on_delete   = CASCADE
  }
  index "idx_subjects_user_name_lower" {
    unique = true
    on {
      column = column.user_id
    }
    on {
      expr = "lower(name)"
    }
  }
}

table "slots" {
  schema = schema.public
  column "id" {
    type = bigserial
  }
  column "user_id" {
    type = bigint
  }
  column "challenge_id" {
    type = bigint
  }
  column "subject_id" {
    type = bigint
    null = true
  }
  column "slot_type" {
    type = text
  }
  column "title" {
    type = text
    null = true
  }
  column "max_duration_seconds" {
    type = integer
  }
  column "status" {
    type    = text
    default = "running"
  }
  column "started_at" {
    type    = timestamptz
    default = sql("now()")
  }
  column "ended_at" {
    type = timestamptz
    null = true
  }
  column "last_seen_at" {
    type    = timestamptz
    default = sql("now()")
  }
  column "paused_seconds" {
    type    = integer
    default = 0
  }
  column "active_seconds" {
    type    = integer
    default = 0
  }
  column "questions_attempted" {
    type = integer
    null = true
  }
  column "created_at" {
    type    = timestamptz
    default = sql("now()")
  }
  primary_key {
    columns = [column.id]
  }
  foreign_key "fk_slots_user" {
    columns     = [column.user_id]
    ref_columns = [table.users.column.id]
    on_delete   = CASCADE
  }
  foreign_key "fk_slots_challenge" {
    columns     = [column.challenge_id]
    ref_columns = [table.challenges.column.id]
    on_delete   = CASCADE
  }
  foreign_key "fk_slots_subject" {
    columns     = [column.subject_id]
    ref_columns = [table.subjects.column.id]
    on_delete   = RESTRICT
  }
  check "slots_type_valid" {
    expr = "slot_type IN ('study', 'test')"
  }
  check "slots_status_valid" {
    expr = "status IN ('running', 'paused', 'completed', 'auto_closed')"
  }
  check "slots_study_max_2h" {
    expr = "slot_type <> 'study' OR (subject_id IS NOT NULL AND max_duration_seconds BETWEEN 60 AND 7200)"
  }
  check "slots_test_positive_duration" {
    expr = "slot_type <> 'test' OR max_duration_seconds > 0"
  }
  index "idx_slots_one_active_per_user" {
    unique  = true
    columns = [column.user_id]
    where   = "status IN ('running', 'paused')"
  }
  index "idx_slots_user_started" {
    columns = [column.user_id, column.started_at]
  }
}

table "study_pauses" {
  schema = schema.public
  column "id" {
    type = bigserial
  }
  column "slot_id" {
    type = bigint
  }
  column "paused_at" {
    type = timestamptz
  }
  column "resumed_at" {
    type = timestamptz
    null = true
  }
  column "reason" {
    type    = text
    default = "manual"
  }
  primary_key {
    columns = [column.id]
  }
  foreign_key "fk_study_pauses_slot" {
    columns     = [column.slot_id]
    ref_columns = [table.slots.column.id]
    on_delete   = CASCADE
  }
  check "study_pauses_reason_valid" {
    expr = "reason IN ('manual', 'connection_lost')"
  }
}

table "test_analyses" {
  schema = schema.public
  column "slot_id" {
    type = bigint
  }
  column "total_questions" {
    type = integer
    null = true
  }
  column "correct_count" {
    type = integer
    null = true
  }
  column "incorrect_count" {
    type = integer
    null = true
  }
  column "unattempted_count" {
    type = integer
    null = true
  }
  column "marks_obtained" {
    type = numeric(6, 2)
    null = true
  }
  column "mistake_categories" {
    type    = jsonb
    default = sql("'[]'::jsonb")
  }
  column "notes" {
    type = text
    null = true
  }
  column "submitted_at" {
    type    = timestamptz
    default = sql("now()")
  }
  primary_key {
    columns = [column.slot_id]
  }
  foreign_key "fk_test_analyses_slot" {
    columns     = [column.slot_id]
    ref_columns = [table.slots.column.id]
    on_delete   = CASCADE
  }
}
