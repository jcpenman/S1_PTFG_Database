DROP TRIGGER SGAS.NOM_IUD;

CREATE OR REPLACE TRIGGER SGAS.NOM_IUD
   AFTER INSERT OR DELETE OR UPDATE OF NOMINEE_id,
                                       FORENAME,
                                       SURNAME,
                                       COMPANY_NAME,
                                       PAYEE_NAME,
                                       HOUSE_NO_NAME,
                                       ADDR_L1,
                                       ADDR_L2,
                                       ADDR_L3,
                                       ADDR_L4,
                                       POST_CODE,
                                       TELEPHONE_NO,
                                       ACCOUNT_NO,
                                       SORT_CODE,
                                       PAYMENT_METHOD,
                                       LAST_UPDATED_BY
   ON SGAS.NOMINEE    FOR EACH ROW
DECLARE
   p_aud_date       DATE                                        := SYSDATE;
   p_column_name    NOMINEE_aud.column_name%TYPE    := NULL;
   p_table_pkey1    NOMINEE_aud.table_pkey1%TYPE
                                               := :OLD.NOMINEE_id;
   p_table_pkey2    NOMINEE_aud.table_pkey2%TYPE    := NULL;
   p_table_pkey3    NOMINEE_aud.table_pkey3%TYPE    := NULL;
   p_table_pkey4    NOMINEE_aud.table_pkey4%TYPE    := NULL;
   p_table_pkey5    NOMINEE_aud.table_pkey5%TYPE    := NULL;
   p_old            NOMINEE_aud.OLD%TYPE            := NULL;
   p_new            NOMINEE_aud.NEW%TYPE            := NULL;
   p_action         NOMINEE_aud.action%TYPE         := NULL;
   p_username       NOMINEE_aud.username%TYPE       := :NEW.LAST_UPDATED_BY;
   p_stud_ref_no    NOMINEE_aud.stud_ref_no%TYPE    := NULL;
   p_inst_code      NOMINEE_aud.inst_code%TYPE      := NULL;
   p_session_code   NOMINEE_aud.session_code%TYPE   := NULL;
BEGIN
   IF INSERTING
   THEN
      p_action := 'I';
      p_table_pkey1 := :NEW.NOMINEE_id;
   ELSIF UPDATING
   THEN
      p_action := 'U';
   ELSIF DELETING
   THEN
      p_action := 'D';
      p_table_pkey1 := :OLD.NOMINEE_id;
      p_username := :OLD.LAST_UPDATED_BY;
   END IF;

   p_column_name := 'NOMINEE_ID';
   p_old := :OLD.NOMINEE_id;
   p_new := :NEW.NOMINEE_id;
   pk_steps_aud.ins_nom_aud (p_aud_date,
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
   p_column_name := 'FORENAME';
   p_old := TO_CHAR (:OLD.forename);
   p_new := TO_CHAR (:NEW.forename);
   pk_steps_aud.ins_nom_aud (p_aud_date,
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
   pk_steps_aud.ins_nom_aud (p_aud_date,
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
   p_column_name := 'COMPANY_NAME';
   p_old := TO_CHAR (:OLD.company_name);
   p_new := TO_CHAR (:NEW.company_name);
   pk_steps_aud.ins_nom_aud (p_aud_date,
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
   p_column_name := 'PAYEE_NAME';
   p_old := TO_CHAR (:OLD.payee_name);
   p_new := TO_CHAR (:NEW.payee_name);
   pk_steps_aud.ins_nom_aud (p_aud_date,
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
   p_column_name := 'HOUSE_NO_NAME';
   p_old := TO_CHAR (:OLD.house_no_name);
   p_new := TO_CHAR (:NEW.house_no_name);
   pk_steps_aud.ins_nom_aud (p_aud_date,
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
   p_column_name := 'ADDR_L1';
   p_old := TO_CHAR (:OLD.addr_l1);
   p_new := TO_CHAR (:NEW.addr_l1);
   pk_steps_aud.ins_nom_aud (p_aud_date,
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
   p_column_name := 'ADDR_L2';
   p_old := TO_CHAR (:OLD.addr_l2);
   p_new := TO_CHAR (:NEW.addr_l2);
   pk_steps_aud.ins_nom_aud (p_aud_date,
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
   p_column_name := 'ADDR_L3';
   p_old := TO_CHAR (:OLD.addr_l3);
   p_new := TO_CHAR (:NEW.addr_l3);
   pk_steps_aud.ins_nom_aud (p_aud_date,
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
   p_column_name := 'ADDR_L4';
   p_old := TO_CHAR (:OLD.addr_l4);
   p_new := TO_CHAR (:NEW.addr_l4);
   pk_steps_aud.ins_nom_aud (p_aud_date,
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
   p_column_name := 'POST_CODE';
   p_old := TO_CHAR (:OLD.post_code);
   p_new := TO_CHAR (:NEW.post_code);
   pk_steps_aud.ins_nom_aud (p_aud_date,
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
   p_column_name := 'TELEPHONE_NO';
   p_old := TO_CHAR (:OLD.telephone_no);
   p_new := TO_CHAR (:NEW.telephone_no);
   pk_steps_aud.ins_nom_aud (p_aud_date,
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
   p_column_name := 'ACCOUNT_NO';
   p_old := TO_CHAR (:OLD.account_no);
   p_new := TO_CHAR (:NEW.account_no);
   pk_steps_aud.ins_nom_aud (p_aud_date,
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
   p_column_name := 'SORT_CODE';
   p_old := TO_CHAR (:OLD.sort_code);
   p_new := TO_CHAR (:NEW.sort_code);
   pk_steps_aud.ins_nom_aud (p_aud_date,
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
   p_column_name := 'PAYMENT_METHOD';
   p_old := TO_CHAR (:OLD.payment_method);
   p_new := TO_CHAR (:NEW.payment_method);
   pk_steps_aud.ins_nom_aud (p_aud_date,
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
   pk_steps_aud.ins_nom_aud (p_aud_date,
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
END nom_iud;
/
