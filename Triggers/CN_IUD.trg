DROP TRIGGER SGAS.CN_IUD;

CREATE OR REPLACE TRIGGER SGAS.CN_IUD
   AFTER INSERT OR DELETE OR UPDATE OF CATEGORY, LAST_UPDATED_BY
   ON SGAS.COUNTRY    FOR EACH ROW
DECLARE
   p_aud_date       DATE                            := SYSDATE;
   p_column_name    country_aud.column_name%TYPE    := NULL;
   p_table_pkey1    country_aud.table_pkey1%TYPE    := :OLD.country_code;
   p_table_pkey2    country_aud.table_pkey2%TYPE    := NULL;
   p_table_pkey3    country_aud.table_pkey3%TYPE    := NULL;
   p_table_pkey4    country_aud.table_pkey4%TYPE    := NULL;
   p_table_pkey5    country_aud.table_pkey5%TYPE    := NULL;
   p_old            country_aud.OLD%TYPE            := NULL;
   p_new            country_aud.NEW%TYPE            := NULL;
   p_action         country_aud.action%TYPE         := NULL;
   p_username       country_aud.username%TYPE       := :NEW.LAST_UPDATED_BY;
   p_stud_ref_no    country_aud.stud_ref_no%TYPE    := NULL;
   p_inst_code      country_aud.inst_code%TYPE      := NULL;
   p_session_code   country_aud.session_code%TYPE   := NULL;
BEGIN
   IF INSERTING
   THEN
      p_action := 'I';
      p_table_pkey1 := :NEW.country_code;
   ELSIF UPDATING
   THEN
      p_action := 'U';
   ELSIF DELETING
   THEN
      p_action := 'D';
      p_table_pkey1 := :OLD.country_code;
      p_username := :OLD.last_updated_by;
   END IF;

   p_column_name := 'CATEGORY';
   p_old := TO_CHAR (:OLD.CATEGORY);
   p_new := TO_CHAR (:NEW.CATEGORY);
   pk_steps_aud.ins_cn_aud (p_aud_date,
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
   pk_steps_aud.ins_cn_aud (p_aud_date,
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
END cn_iud;
/
