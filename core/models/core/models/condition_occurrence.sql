MODEL(
    name omop_db.CONDITION_OCCURRENCE,
    kind FULL,
    columns(
        condition_occurrence_id INT NOT NULL,
        person_id INT NOT NULL,
        condition_concept_id INT,
        condition_start_date DATE,
        condition_start_datetime DATETIME,
        condition_end_date DATE,
        condition_end_datetime DATETIME,
        condition_type_concept_id INT,
        condition_status_concept_id INT,
        stop_reason VARCHAR(50),
        provider_id INT,
        visit_occurrence_id INT,
        condition_source_value VARCHAR(255),
        condition_source_concept_id INT,
        condition_status_source_value VARCHAR(50)
    )
);

SELECT
    c.condition_id AS condition_occurrence_id,

    c.patient_id AS person_id,

    -- Temporary value until OMOP vocabulary mapping is added
    0 AS condition_concept_id,

    DATE(c.onset_date) AS condition_start_date,

    c.onset_date AS condition_start_datetime,

    NULL AS condition_end_date,

    NULL AS condition_end_datetime,

    -- Condition recorded from EHR
    32817 AS condition_type_concept_id,

    CASE
        WHEN c.clinical_status = 'ACTIVE' THEN 4230359
        WHEN c.clinical_status = 'INACTIVE' THEN 4033240
        ELSE 0
    END AS condition_status_concept_id,

    NULL AS stop_reason,

    NULL AS provider_id,

    NULL AS visit_occurrence_id,

    -- Keep original OpenMRS information
    COALESCE(
        c.condition_non_coded,
        CAST(c.condition_coded AS CHAR)
    ) AS condition_source_value,

    0 AS condition_source_concept_id,

    c.clinical_status AS condition_status_source_value

FROM openmrs.conditions AS c

WHERE c.voided = 0;