UPDATE sample s
SET observation_unit_id = ou.id
FROM observation_unit ou
WHERE s.observation_unit_id IS NULL
  AND s.additional_info ? 'obsUnitID'
  AND ou.id::text = s.additional_info ->> 'obsUnitID';

UPDATE sample
SET additional_info = additional_info - 'obsUnitID'
WHERE additional_info ? 'obsUnitID';
