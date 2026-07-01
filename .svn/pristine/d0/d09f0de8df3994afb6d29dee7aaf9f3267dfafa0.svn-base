DROP VIEW ILA500.VU_LEARNER_DUPLICATES;

/* Formatted on 13/11/2014 14:49:06 (QP5 v5.215.12089.38647) */
CREATE OR REPLACE FORCE VIEW ILA500.VU_LEARNER_DUPLICATES
(
   SOURCE_DATABASE,
   SESSION_YEAR,
   REF_NUM,
   FIRST_NAME,
   LAST_NAME,
   DOB
)
AS
   (SELECT DISTINCT 'ILA500' AS source_database,
                    NULL AS session_year,
                    l.learner_id AS ref_num,
                    l.forename AS first_name,
                    l.surname AS last_name,
                    TRUNC (l.dob) AS dob
      FROM learner l
    UNION
    SELECT 'STEPS' AS source_database,
           sg.session_code AS session_year,
           TO_CHAR (sg.stud_ref_no) AS ref_num,
           sg.forenames AS first_name,
           sg.surname AS last_name,
           sg.dob AS dob
      FROM sgas.stud_session sg
     WHERE sg.session_code = (SELECT cval
                                FROM ila500_config_data
                               WHERE ITEM_NAME = 'CURRENT_SESSION')
);
