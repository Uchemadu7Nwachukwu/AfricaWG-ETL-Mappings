MODEL(
    name omop_db.VISIT_OCCURRENCE,
    kind FULL,
    columns(
        visit_occurrence_id INT NOT NULL,
        person_id INT NOT NULL,
        visit_concept_id INT,
        visit_start_date DATE,
        visit_start_datetime DATETIME,
        visit_end_date DATE,
        visit_end_datetime DATETIME,
        visit_type_concept_id INT,
        provider_id INT,
        care_site_id INT,
        visit_source_value VARCHAR(50)
    )
);

SELECT
    v.visit_id AS visit_occurrence_id,
    v.patient_id AS person_id,
    0 AS visit_concept_id,
    DATE(v.date_started) AS visit_start_date,
    v.date_started AS visit_start_datetime,
    DATE(v.date_stopped) AS visit_end_date,
    v.date_stopped AS visit_end_datetime,
    0 AS visit_type_concept_id,
    NULL AS provider_id,
    NULL AS care_site_id,
    CAST(v.visit_type_id AS CHAR) AS visit_source_value
FROM openmrs.visit AS v
WHERE v.voided = 0;