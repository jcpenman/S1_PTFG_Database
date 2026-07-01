DROP TRIGGER SGAS.AUTH_STUD_IUD;

CREATE OR REPLACE TRIGGER SGAS.AUTH_STUD_IUD
   AFTER INSERT OR DELETE OR UPDATE OF auth_stud_id,
                                       stud_ref_no,
                                       web_user_id,
                                       last_updated_by
   ON SGAS.AUTHENTICATE_STUD    FOR EACH ROW
DECLARE
   p_aud_date       DATE                             := SYSDATE;
   p_column_name    AUTHENTICATE_STUD_AUD.column_name%TYPE    := NULL;
   p_table_pkey1    AUTHENTICATE_STUD_AUD.table_pkey1%TYPE
                                               := :OLD.auth_stud_id;
   p_table_pkey2    AUTHENTICATE_STUD_AUD.table_pkey2%TYPE    := NULL;
   p_table_pkey3    AUTHENTICATE_STUD_AUD.table_pkey3%TYPE    := NULL;
   p_table_pkey4    AUTHENTICATE_STUD_AUD.table_pkey4%TYPE    := NULL;
   p_table_pkey5    AUTHENTICATE_STUD_AUD.table_pkey5%TYPE    := NULL;
   p_old            AUTHENTICATE_STUD_AUD.OLD%TYPE            := NULL;
   p_new            AUTHENTICATE_STUD_AUD.NEW%TYPE            := NULL;
   p_action         AUTHENTICATE_STUD_AUD.action%TYPE         := NULL;
   p_username       AUTHENTICATE_STUD_AUD.username%TYPE       := :NEW.LAST_UPDATED_BY;
   p_stud_ref_no    AUTHENTICATE_STUD_AUD.stud_ref_no%TYPE    := NULL;
   p_inst_code      AUTHENTICATE_STUD_AUD.inst_code%TYPE      := NULL;
   p_session_code   AUTHENTICATE_STUD_AUD.session_code%TYPE   := NULL;
BEGIN
   IF INSERTING
   THEN
      p_action := 'I';
      p_table_pkey1 := :NEW.auth_stud_id;
   ELSIF UPDATING
   THEN
      p_action := 'U';
   ELSIF DELETING
   THEN
      p_action := 'D';
      p_table_pkey1 := :OLD.auth_stud_id;
      p_username := :OLD.last_updated_by;
   END IF;

   p_column_name := 'AUTH_STUD_ID';
   p_old := :OLD.auth_stud_id;
   p_new := :NEW.auth_stud_id;
   pk_steps_aud.ins_auth_stud_aud (p_aud_date,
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
   pk_steps_aud.ins_auth_stud_aud (p_aud_date,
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
   p_column_name := 'WEB_USER_ID';
   p_old := TO_CHAR (:OLD.web_user_id);
   p_new := TO_CHAR (:NEW.web_user_id);
   pk_steps_aud.ins_auth_stud_aud (p_aud_date,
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
   pk_steps_aud.ins_auth_stud_aud (p_aud_date,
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
END auth_stud_iud;
/
