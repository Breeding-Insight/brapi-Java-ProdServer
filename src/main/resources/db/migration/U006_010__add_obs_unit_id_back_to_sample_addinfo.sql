UPDATE sample
SET additional_info = jsonb_set(COALESCE(additional_info, '{}'::jsonb), '{obsUnitID}', to_jsonb(observation_unit_id::text))
WHERE observation_unit_id IS NOT NULL;
