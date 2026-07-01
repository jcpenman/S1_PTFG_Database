DROP TRIGGER SGAS.BED_IUD;

CREATE OR REPLACE TRIGGER SGAS.BED_IUD
   AFTER INSERT OR DELETE OR UPDATE OF income, assistance_amount, dob, last_updated_by
   ON SGAS.BENEFACTOR_DEPENDANT    FOR EACH ROW
DECLARE
   p_aud_date       DATE                                         := SYSDATE;
   p_column_name    benefactor_dependant_aud.column_name%TYPE    := NULL;
   p_table_pkey1    benefactor_dependant_aud.table_pkey1%TYPE  := :OLD.bed_id;
   p_table_pkey2    benefactor_dependant_aud.table_pkey2%TYPE    := NULL;
   p_table_pkey3    benefactor_dependant_aud.table_pkey3%TYPE    := NULL;
   p_table_pkey4    benefactor_dependant_aud.table_pkey4%TYPE    := NULL;
   p_table_pkey5    benefactor_dependant_aud.table_pkey5%TYPE    := NULL;
   p_old            benefactor_dependant_aud.OLD%TYPE            := NULL;
   p_new            benefactor_dependant_aud.NEW%TYPE            := NULL;
   p_action         benefactor_dependant_aud.action%TYPE         := NULL;
   p_username       benefactor_dependant_aud.username%TYPE       := :NEW.LAST_UPDATED_BY;
   p_stud_ref_no    benefactor_dependant_aud.stud_ref_no%TYPE    := NULL;
   p_inst_code      benefactor_dependant_aud.inst_code%TYPE      := NULL;
   p_session_code   benefactor_dependant_aud.session_code%TYPE   := NULL;
BEGIN
   IF INSERTING
   THEN
      p_action := 'I';
      p_table_pkey1 := :NEW.bed_id;
   ELSIF UPDATING
   THEN
      p_action := 'U';
   ELSIF DELETING
   THEN
      p_action := 'D';
      p_table_pkey1 := :OLD.bed_id;
      p_username := :OLD.last_updated_by;
   END IF;

   p_column_name := 'INCOME';
   p_old := TO_CHAR (:OLD.income);
   p_new := TO_CHAR (:NEW.income);
   pk_steps_aud.ins_bed_aud (p_aud_date,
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
   p_column_name := 'ASSISTANCE_AMOUNT';
   p_old := TO_CHAR (:OLD.assistance_amount);
   p_new := TO_CHAR (:NEW.assistance_amount);
   pk_steps_aud.ins_bed_aud (p_aud_date,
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
   p_column_name := 'DOB';
   p_old := TO_CHAR (:OLD.dob);
   p_new := TO_CHAR (:NEW.dob);
   pk_steps_aud.ins_bed_aud (p_aud_date,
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
   pk_steps_aud.ins_bed_aud (p_aud_date,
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
END bed_iud;
/
