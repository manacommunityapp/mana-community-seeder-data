-- =============================================================================
-- Scenario 12: Multi-Schema Coverage (finops, forensics, recovery, localization)
-- Ensures all 8 PostgreSQL schemas in mana_test contain realistic test data.
-- Idempotent: safe to run multiple times against mana_test.
-- =============================================================================

DO $$
DECLARE
    v_comm_id  BIGINT;
    v_admin_id BIGINT;
    v_flat1    BIGINT;
BEGIN
    SELECT id INTO v_comm_id FROM manacommunity.community WHERE invite_code = 'LE-MY-HYD' LIMIT 1;
    SELECT id INTO v_admin_id FROM manacommunity.app_user WHERE email = 'admin@manacommunity.com' LIMIT 1;
    SELECT id INTO v_flat1 FROM manacommunity.community_flat WHERE community_id = v_comm_id AND tower_block = 'B' AND flat_number = '806' LIMIT 1;
    IF v_comm_id IS NULL OR v_admin_id IS NULL OR v_flat1 IS NULL THEN
        RAISE EXCEPTION 'Prerequisite missing: run 01_household_flats.sql first.';
    END IF;

    -- 1. finops schema
    INSERT INTO finops.storage_tier_policies (
        asset_class, target_format, hot_tier, hot_days, warm_tier, warm_days, archive_tier, retention_days, notes
    ) VALUES
        ('VISITOR_PHOTO', 'WEBP', 'S3_STANDARD', 30, 'S3_IA', 90, 'GLACIER_IR', 365, 'Gate snapshots retention policy'),
        ('INVOICE_PDF',   'PDF',  'S3_STANDARD', 90, 'S3_IA', 365, 'DEEP_ARCHIVE', 2920, '8-year statutory GST retention')
    ON CONFLICT DO NOTHING;

    INSERT INTO finops.resident_channel_profiles (resident_id, society_id, preferred_channel) VALUES
        ('B-806', v_comm_id, 'FCM_PUSH'),
        ('C-212', v_comm_id, 'WHATSAPP')
    ON CONFLICT DO NOTHING;

    INSERT INTO finops.delivery_routing_events (
        alert_id, society_id, resident_id, visitor_type, selected_initial_channel, current_channel,
        escalation_path_json, winning_channel, resolved_latency_ms, sla_met, status, routing_reason
    ) VALUES
        ('f1111111-1111-1111-1111-111111111101'::uuid, v_comm_id, 'B-806', 'DELIVERY', 'FCM_PUSH', 'FCM_PUSH',
         '["FCM_PUSH","WHATSAPP","IVR"]'::jsonb, 'FCM_PUSH', 1450, true, 'DELIVERED', 'High FCM ack rate')
    ON CONFLICT DO NOTHING;

    INSERT INTO finops.media_compression_audit (audit_id, society_id, asset_class, original_bytes, compressed_bytes, format) VALUES
        ('f1222222-2222-2222-2222-222222222201'::uuid, v_comm_id, 'VISITOR_PHOTO', 420000, 68000, 'WEBP')
    ON CONFLICT DO NOTHING;

    -- 2. forensics schema
    INSERT INTO forensics.bitemporal_ledger_events (
        event_id, society_id, flat_id, unit_code, stream_version, global_seq, event_type,
        effective_date, recorded_at, signed_amount_paise, actor_name, idempotency_key,
        lines_json, prev_event_hash, event_hash
    ) VALUES
        ('f2111111-1111-1111-1111-111111111101'::uuid, v_comm_id, v_flat1, 'B-806', 1, 1, 'INVOICE_POSTED',
         CURRENT_DATE, NOW(), 472000, 'System Billing', 'forensics-seed-001',
         '[{"acct":"AR","dr":472000},{"acct":"MAINT_REV","cr":400000},{"acct":"GST_OUT","cr":72000}]',
         'GENESIS', 'seed-event-hash-0001')
    ON CONFLICT DO NOTHING;

    INSERT INTO forensics.ledger_checkpoints (
        checkpoint_id, society_id, flat_id, unit_code, checkpoint_date, recorded_cutoff, stream_version, balance_paise, state_hash, created_at
    ) VALUES
        ('f2222222-2222-2222-2222-222222222201'::uuid, v_comm_id, v_flat1, 'B-806', CURRENT_DATE, NOW(), 1, 472000, 'seed-state-hash-0001', NOW())
    ON CONFLICT DO NOTHING;

    INSERT INTO forensics.worm_audit_events (
        audit_id, society_id, seq_no, action_type, risk_tier, resource_type, resource_id,
        actor_id, actor_name, reason, old_value_json, new_value_json, ip_address, correlation_id,
        prev_hash, record_hash, ecdsa_signature, recorded_at
    ) VALUES
        ('f2333333-3333-3333-3333-333333333301'::uuid, v_comm_id, 1, 'TARIFF_UPDATED', 'LOW', 'SOCIETY_CONFIG', 'CFG-01',
         v_admin_id, 'Super Admin', 'Seed audit verification entry', '{}', '{"gst_bps":1800}', '127.0.0.1', 'corr-seed-001',
         'GENESIS', 'seed-audit-hash-0001', 'seed-ecdsa-sig-0001', NOW())
    ON CONFLICT DO NOTHING;

    -- 3. recovery schema
    INSERT INTO recovery.gst_backfill_jobs (job_id, incident_ref, status, affected_societies, affected_flats, created_at, updated_at) VALUES
        ('f3111111-1111-1111-1111-111111111101'::uuid, 'INC-SEED-001', 'COMPLETED', 1, 4, NOW(), NOW())
    ON CONFLICT DO NOTHING;

    INSERT INTO recovery.rfid_tag_snapshots (
        tag_id, society_id, vehicle_number, flat_unit_code, tag_status, pre_incident_status, updated_by, updated_at
    ) VALUES
        ('RFID-SEED-0001', v_comm_id, 'TS09EF1234', 'B-806', 'ACTIVE', 'ACTIVE', 'seed-script', NOW())
    ON CONFLICT DO NOTHING;

    INSERT INTO recovery.bulk_mutation_guardrails (
        guard_id, society_id, operation_name, requested_rows, maker_id, decision, reason, created_at
    ) VALUES
        ('f3222222-2222-2222-2222-222222222201'::uuid, v_comm_id, 'SEED_DRY_RUN', 10, v_admin_id, 'APPROVED', 'Test guardrail record', NOW())
    ON CONFLICT DO NOTHING;

    -- 4. localization schema
    INSERT INTO localization.ota_translation_bundles (
        bundle_id, locale, namespace, version_hash, strings_json
    ) VALUES
        ('f4111111-1111-1111-1111-111111111101'::uuid, 'en', 'gate', md5('seed-en-gate'), '{"approve":"Approve","deny":"Deny","delivery":"Delivery"}'),
        ('f4111111-1111-1111-1111-111111111102'::uuid, 'te', 'gate', md5('seed-te-gate'), '{"approve":"అనుమతించు","deny":"తిరస్కరించు","delivery":"డెలివరీ"}')
    ON CONFLICT DO NOTHING;

    INSERT INTO localization.voice_gate_entries (
        entry_id, society_id, guard_user_id, flat_number, guard_locale, resident_locale,
        audio_url, transcript_raw, transcript_translated, detected_visitor_name, status, expires_at
    ) VALUES
        ('f4222222-2222-2222-2222-222222222201'::uuid, v_comm_id, 'GUARD-01', 'B-806', 'te', 'en',
         's3://mana-test/voice/seed-001.opus', 'Swiggy delivery ochindi', 'Swiggy delivery has arrived', 'Swiggy', 'TRANSLATED', NOW() + INTERVAL '7 days')
    ON CONFLICT DO NOTHING;
END $$;
