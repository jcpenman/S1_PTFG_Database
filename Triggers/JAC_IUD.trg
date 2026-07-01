DROP TRIGGER SGAS.JAC_IUD;

CREATE OR REPLACE TRIGGER SGAS.JAC_IUD
   AFTER INSERT OR DELETE OR UPDATE OF all_registered,
                                       ja_case_type,
                                       no_saas_students,
                                       no_non_saas_children,
                                       no_non_saas_parents,
                                       last_updated_by
   ON SGAS.JA_CASE    FOR EACH ROW
DECLARE
   p_aud_date       DATE                            := SYSDATE;
   p_column_name    ja_case_aud.column_name%TYPE    := NULL;
   p_table_pkey1    ja_case_aud.table_pkey1%TYPE    := :OLD.ja_case_id;
   p_table_pkey2    ja_case_aud.table_pkey2%TYPE    := NULL;
   p_table_pkey3    ja_case_aud.table_pkey3%TYPE    := NULL;
   p_table_pkey4    ja_case_aud.table_pkey4%TYPE    := NULL;
   p_table_pkey5    ja_case_aud.table_pkey5%TYPE    := NULL;
   p_old            ja_case_aud.OLD%TYPE            := NULL;
   p_new            ja_case_aud.NEW%TYPE            := NULL;
   p_action         ja_case_aud.action%TYPE         := NULL;
   p_username       ja_case_aud.username%TYPE       := :NEW.LAST_UPDATED_BY;
   p_stud_ref_no    ja_case_aud.stud_ref_no%TYPE    := NULL;
   p_inst_code      ja_case_aud.inst_code%TYPE      := NULL;
   p_session_code   ja_case_aud.session_code%TYPE   := NULL;
BEGIN
   IF INSERTING
   THEN
      p_action := 'I';
      p_table_pkey1 := :NEW.ja_case_id;
   ELSIF UPDATING
   THEN
      p_action := 'U';
   ELSIF DELETING
   THEN
      p_action := 'D';
      p_table_pkey1 := :OLD.ja_case_id;
      p_username := :OLD.LAST_UPDATED_BY;
   END IF;

   p_column_name := 'ALL_REGISTERED';
   p_old := TO_CHAR (:OLD.all_registered);
   p_new := TO_CHAR (:NEW.all_registered);
   pk_steps_aud.ins_jac_aud (p_aud_date,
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
   p_column_name := 'JA_CASE_TYPE';
   p_old := TO_CHAR (:OLD.ja_case_type);
   p_new := TO_CHAR (:NEW.ja_case_type);
   pk_steps_aud.ins_jac_aud (p_aud_date,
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
   p_column_name := 'NO_SAAS_STUDENTS';
   p_old := TO_CHAR (:OLD.no_saas_students);
   p_new := TO_CHAR (:NEW.no_saas_students);
   pk_steps_aud.ins_jac_aud (p_aud_date,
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
   p_column_name := 'NO_NON_SAAS_CHILDREN';
   p_old := TO_CHAR (:OLD.no_non_saas_children);
   p_new := TO_CHAR (:NEW.no_non_saas_children);
   pk_steps_aud.ins_jac_aud (p_aud_date,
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
   p_column_name := 'NO_NON_SAAS_PARENTS';
   p_old := TO_CHAR (:OLD.no_non_saas_parents);
   p_new := TO_CHAR (:NEW.no_non_saas_parents);
   pk_steps_aud.ins_jac_aud (p_aud_date,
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
   p_old := :OLD.LAST_UPDATED_BY;
   p_new := :NEW.LAST_UPDATED_BY;
   pk_steps_aud.ins_jac_aud (p_aud_date,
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
END jac_iud;
/
