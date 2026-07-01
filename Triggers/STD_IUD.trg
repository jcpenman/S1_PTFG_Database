DROP TRIGGER SGAS.STD_IUD;

CREATE OR REPLACE TRIGGER SGAS.STD_IUD
   AFTER INSERT OR DELETE OR UPDATE OF dob,
                                       income,
                                       assist,
                                       emp_status,
                                       relation_id,
                                       interest,
                                       include,
                                       first_name,
                                       surname,
                                       last_updated_by
   ON SGAS.STUD_DEPENDANT    FOR EACH ROW
DECLARE
   p_aud_date       DATE                                   := SYSDATE;
   p_column_name    stud_dependant_aud.column_name%TYPE    := NULL;
   p_table_pkey1    stud_dependant_aud.table_pkey1%TYPE
                                                     := TO_CHAR (:OLD.std_id);
   p_table_pkey2    stud_dependant_aud.table_pkey2%TYPE    := NULL;
   p_table_pkey3    stud_dependant_aud.table_pkey3%TYPE    := NULL;
   p_table_pkey4    stud_dependant_aud.table_pkey4%TYPE    := NULL;
   p_table_pkey5    stud_dependant_aud.table_pkey5%TYPE    := NULL;
   p_old            stud_dependant_aud.OLD%TYPE            := NULL;
   p_new            stud_dependant_aud.NEW%TYPE            := NULL;
   p_action         stud_dependant_aud.action%TYPE         := NULL;
   p_username       stud_dependant_aud.username%TYPE       := :NEW.LAST_UPDATED_BY;
   p_stud_ref_no    stud_dependant_aud.stud_ref_no%TYPE    := NULL;
   p_inst_code      stud_dependant_aud.inst_code%TYPE      := NULL;
   p_session_code   stud_dependant_aud.session_code%TYPE   := NULL;
BEGIN
   IF INSERTING
   THEN
      p_action := 'I';
      p_table_pkey1 := :NEW.std_id;
   ELSIF UPDATING
   THEN
      p_action := 'U';
   ELSIF DELETING
   THEN
      p_action := 'D';
      p_table_pkey1 := :OLD.std_id;
      p_username := :OLD.last_updated_by;
   END IF;

   p_column_name := 'DOB';
   p_old := TO_CHAR (:OLD.dob, 'DD/MM/YYYY HH24:MI');
   p_new := TO_CHAR (:NEW.dob, 'DD/MM/YYYY HH24:MI');
   pk_steps_aud.ins_std_aud (p_aud_date,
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
   p_column_name := 'INCOME';
   p_old := TO_CHAR (:OLD.income);
   p_new := TO_CHAR (:NEW.income);
   pk_steps_aud.ins_std_aud (p_aud_date,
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
   p_column_name := 'ASSIST';
   p_old := TO_CHAR (:OLD.assist);
   p_new := TO_CHAR (:NEW.assist);
   pk_steps_aud.ins_std_aud (p_aud_date,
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
   p_column_name := 'EMP_STATUS';
   p_old := TO_CHAR (:OLD.emp_status);
   p_new := TO_CHAR (:NEW.emp_status);
   pk_steps_aud.ins_std_aud (p_aud_date,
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
   p_column_name := 'RELATION_ID';
   p_old := TO_CHAR (:OLD.relation_id);
   p_new := TO_CHAR (:NEW.relation_id);
   pk_steps_aud.ins_std_aud (p_aud_date,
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
   p_column_name := 'INTEREST';
   p_old := TO_CHAR (:OLD.interest);
   p_new := TO_CHAR (:NEW.interest);
   pk_steps_aud.ins_std_aud (p_aud_date,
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
   p_column_name := 'INCLUDE';
   p_old := :OLD.include;
   p_new := :NEW.include;
   pk_steps_aud.ins_std_aud (p_aud_date,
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
   p_column_name := 'FIRST_NAME';
   p_old := TO_CHAR (:OLD.first_name);
   p_new := TO_CHAR (:NEW.first_name);
   pk_steps_aud.ins_std_aud (p_aud_date,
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
   p_column_name := 'SURNAME';
   p_old := TO_CHAR (:OLD.surname);
   p_new := TO_CHAR (:NEW.surname);
   pk_steps_aud.ins_std_aud (p_aud_date,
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
   pk_steps_aud.ins_std_aud (p_aud_date,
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
END std_iud;
/
