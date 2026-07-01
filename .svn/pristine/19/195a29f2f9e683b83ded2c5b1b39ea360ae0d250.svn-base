DROP TRIGGER SGAS.STAPP_IUD;

CREATE OR REPLACE TRIGGER SGAS.STAPP_IUD
   AFTER INSERT OR DELETE OR UPDATE OF award_letter_sent_date,
                                       date_calculated,
                                       last_updated_by
   ON SGAS.STUD_APP_PROG    FOR EACH ROW
DECLARE
   p_aud_date       DATE                                  := SYSDATE;
   p_column_name    stud_app_prog_aud.column_name%TYPE    := NULL;
   p_table_pkey1    stud_app_prog_aud.table_pkey1%TYPE    := :OLD.stud_ref_no;
   p_table_pkey2    stud_app_prog_aud.table_pkey2%TYPE    := NULL;
   p_table_pkey3    stud_app_prog_aud.table_pkey3%TYPE    := NULL;
   p_table_pkey4    stud_app_prog_aud.table_pkey4%TYPE    := NULL;
   p_table_pkey5    stud_app_prog_aud.table_pkey5%TYPE    := NULL;
   p_old            stud_app_prog_aud.OLD%TYPE            := NULL;
   p_new            stud_app_prog_aud.NEW%TYPE            := NULL;
   p_action         stud_app_prog_aud.action%TYPE         := NULL;
   p_username       stud_app_prog_aud.username%TYPE       := :NEW.last_updated_by;
   p_stud_ref_no    stud_app_prog_aud.stud_ref_no%TYPE    := :OLD.stud_ref_no;
   p_inst_code      stud_app_prog_aud.inst_code%TYPE      := NULL;
   p_session_code   stud_app_prog_aud.session_code%TYPE   := NULL;
   p_table_name     VARCHAR2 (32)                         := 'STUD_APP_PROG';
BEGIN
   IF INSERTING
   THEN
      p_action := 'I';
      p_table_pkey1 := :NEW.stud_ref_no;
      p_stud_ref_no := :NEW.stud_ref_no;
   ELSIF UPDATING
   THEN
      p_action := 'U';
   ELSIF DELETING
   THEN
      p_action := 'D';
      p_table_pkey1 := :OLD.stud_ref_no;
      p_stud_ref_no := :OLD.stud_ref_no;
      p_username    := :OLD.last_updated_by;
   END IF;

   p_column_name := 'AWARD_LETTER_SENT_DATE';
   p_old := :OLD.award_letter_sent_date;
   p_new := :NEW.award_letter_sent_date;
   pk_steps_aud.ins_stapp_aud (p_aud_date,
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
   p_column_name := 'DATE_CALCULATED';
   p_old := :OLD.date_calculated;
   p_new := :NEW.date_calculated;
   pk_steps_aud.ins_stapp_aud (p_aud_date,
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
   pk_steps_aud.ins_stapp_aud (p_aud_date,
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
END stapp_iud;
/
