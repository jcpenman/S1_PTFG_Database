DROP TRIGGER SGAS.SQD_IUD;

CREATE OR REPLACE TRIGGER SGAS.SQD_IUD
   AFTER INSERT OR DELETE OR UPDATE OF qa_type, qa_level, last_updated_by
   ON SGAS.STEPS_QA_DATA    FOR EACH ROW
DECLARE
   p_aud_date       DATE                                  := SYSDATE;
   p_column_name    steps_qa_data_aud.column_name%TYPE    := NULL;
   p_table_pkey1    steps_qa_data_aud.table_pkey1%TYPE
                                                   := TO_CHAR (:OLD.username);
   p_table_pkey2    steps_qa_data_aud.table_pkey2%TYPE    := NULL;
   p_table_pkey3    steps_qa_data_aud.table_pkey3%TYPE    := NULL;
   p_table_pkey4    steps_qa_data_aud.table_pkey4%TYPE    := NULL;
   p_table_pkey5    steps_qa_data_aud.table_pkey5%TYPE    := NULL;
   p_old            steps_qa_data_aud.OLD%TYPE            := NULL;
   p_new            steps_qa_data_aud.NEW%TYPE            := NULL;
   p_action         steps_qa_data_aud.action%TYPE         := NULL;
   p_username       steps_qa_data_aud.username%TYPE       := :NEW.LAST_UPDATED_BY;
   p_stud_ref_no    steps_qa_data_aud.stud_ref_no%TYPE    := NULL;
   p_inst_code      steps_qa_data_aud.inst_code%TYPE      := NULL;
   p_session_code   steps_qa_data_aud.session_code%TYPE   := NULL;
BEGIN
   IF INSERTING
   THEN
      p_action := 'I';
      p_table_pkey1 := :NEW.username;
   ELSIF UPDATING
   THEN
      p_action := 'U';
   ELSIF DELETING
   THEN
      p_action := 'D';
      p_table_pkey1 := :OLD.username;
      p_username := :OLD.last_updated_by;
   END IF;

   p_column_name := 'QA_TYPE';
   p_old := TO_CHAR (:OLD.qa_type);
   p_new := TO_CHAR (:NEW.qa_type);
   pk_steps_aud.ins_sqd_aud (p_aud_date,
                             p_column_name,
                             p_table_pkey1,
                             p_table_pkey2,
                             p_table_pkey3,
                             p_table_pkey4,
                             p_table_pkey5,
                             p_old,
                             p_new,
                             p_action,
                             p_username,
                             p_stud_ref_no,
                             p_inst_code,
                             p_session_code
                            );
   p_column_name := 'QA_LEVEL';
   p_old := TO_CHAR (:OLD.qa_level);
   p_new := TO_CHAR (:NEW.qa_level);
   pk_steps_aud.ins_sqd_aud (p_aud_date,
                             p_column_name,
                             p_table_pkey1,
                             p_table_pkey2,
                             p_table_pkey3,
                             p_table_pkey4,
                             p_table_pkey5,
                             p_old,
                             p_new,
                             p_action,
                             p_username,
                             p_stud_ref_no,
                             p_inst_code,
                             p_session_code
                            );
   p_column_name := 'LAST_UPDATED_BY';
   p_old := :OLD.last_updated_by;
   p_new := :NEW.last_updated_by;
   pk_steps_aud.ins_sqd_aud (p_aud_date,
                             p_column_name,
                             p_table_pkey1,
                             p_table_pkey2,
                             p_table_pkey3,
                             p_table_pkey4,
                             p_table_pkey5,
                             p_old,
                             p_new,
                             p_action,
                             p_username,
                             p_stud_ref_no,
                             p_inst_code,
                             p_session_code
                            );
END sqd_iud;
/
