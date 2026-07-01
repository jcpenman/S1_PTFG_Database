DROP TRIGGER SGAS.STUD_NOM_IUD;

CREATE OR REPLACE TRIGGER SGAS.STUD_NOM_IUD
   AFTER INSERT OR DELETE OR UPDATE OF stud_nom_id, stud_ref_no, nominee_id, last_updated_by
   ON SGAS.STUD_NOMINEE    FOR EACH ROW
DECLARE
   p_aud_date       DATE                                 := SYSDATE;
   p_column_name    stud_nominee_aud.column_name%TYPE    := NULL;
   p_table_pkey1    stud_nominee_aud.table_pkey1%TYPE    := :OLD.stud_nom_id;
   p_table_pkey2    stud_nominee_aud.table_pkey2%TYPE    := NULL;
   p_table_pkey3    stud_nominee_aud.table_pkey3%TYPE    := NULL;
   p_table_pkey4    stud_nominee_aud.table_pkey4%TYPE    := NULL;
   p_table_pkey5    stud_nominee_aud.table_pkey5%TYPE    := NULL;
   p_old            stud_nominee_aud.OLD%TYPE            := NULL;
   p_new            stud_nominee_aud.NEW%TYPE            := NULL;
   p_action         stud_nominee_aud.action%TYPE         := NULL;
   p_username       stud_nominee_aud.username%TYPE       := :NEW.LAST_UPDATED_BY;
   p_stud_ref_no    stud_nominee_aud.stud_ref_no%TYPE    := NULL;
   p_inst_code      stud_nominee_aud.inst_code%TYPE      := NULL;
   p_session_code   stud_nominee_aud.session_code%TYPE   := NULL;
BEGIN
   IF INSERTING
   THEN
      p_action := 'I';
      p_table_pkey1 := :NEW.stud_nom_id;
   ELSIF UPDATING
   THEN
      p_action := 'U';
   ELSIF DELETING
   THEN
      p_action := 'D';
      p_table_pkey1 := :OLD.stud_nom_id;
      p_username := :OLD.last_updated_by;
   END IF;

   p_column_name := 'STUD_NOM_ID';
   p_old := :OLD.stud_nom_id;
   p_new := :NEW.stud_nom_id;
   pk_steps_aud.ins_stud_nom_aud (p_aud_date,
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
   p_column_name := 'STUD_REF_NO';
   p_old := TO_CHAR (:OLD.stud_ref_no);
   p_new := TO_CHAR (:NEW.stud_ref_no);
   pk_steps_aud.ins_stud_nom_aud (p_aud_date,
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
   p_column_name := 'NOMINEE_ID';
   p_old := TO_CHAR (:OLD.nominee_id);
   p_new := TO_CHAR (:NEW.nominee_id);
   pk_steps_aud.ins_stud_nom_aud (p_aud_date,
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
   pk_steps_aud.ins_stud_nom_aud (p_aud_date,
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
END stud_nom_iud;
/
