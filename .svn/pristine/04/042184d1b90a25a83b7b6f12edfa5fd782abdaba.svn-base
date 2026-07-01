DROP TRIGGER SGAS.PAY_IUD;

CREATE OR REPLACE TRIGGER SGAS.PAY_IUD
   AFTER INSERT OR DELETE OR UPDATE OF  PAYEE_ID,
                                        PAYEE_REF_ID,
                                        PAYEE_TYPE,
                                        PAYMENT_TYPE,
                                        OUTSTANDING_AMOUNT,
                                        PREV_OUTSTANDING_AMOUNT,
                                        LAST_UPDATED_BY
                                              
ON SGAS.PAYEE FOR EACH ROW
DECLARE
   p_aud_date       DATE                                  := SYSDATE;
   p_column_name    PAYEE_aud.column_name%TYPE    := NULL;
   p_table_pkey1    PAYEE_aud.table_pkey1%TYPE
                                               := :OLD.PAYEE_ID;
   p_table_pkey2    PAYEE_aud.table_pkey2%TYPE    := NULL;
   p_table_pkey3    PAYEE_aud.table_pkey3%TYPE    := NULL;
   p_table_pkey4    PAYEE_aud.table_pkey4%TYPE    := NULL;
   p_table_pkey5    PAYEE_aud.table_pkey5%TYPE    := NULL;
   p_old            PAYEE_aud.OLD%TYPE            := NULL;
   p_new            PAYEE_aud.NEW%TYPE            := NULL;
   p_action         PAYEE_aud.action%TYPE         := NULL;
   p_username       PAYEE_aud.username%TYPE       := :NEW.LAST_UPDATED_BY;
   p_stud_ref_no    PAYEE_aud.stud_ref_no%TYPE    := NULL;
   p_inst_code      PAYEE_aud.inst_code%TYPE      := NULL;
   p_session_code   PAYEE_aud.session_code%TYPE   := NULL;
BEGIN
   IF INSERTING
   THEN
      p_action := 'I';
      p_table_pkey1 := :NEW.PAYEE_ID;
   ELSIF UPDATING
   THEN
      p_action := 'U';
   ELSIF DELETING
   THEN
      p_action := 'D';
      p_table_pkey1 := :OLD.PAYEE_ID;
      p_username := :OLD.LAST_UPDATED_BY;
   END IF;

   p_column_name := 'PAYEE_ID';
   p_old := :OLD.PAYEE_ID;
   p_new := :NEW.PAYEE_ID;
   pk_steps_aud.ins_pay_aud (p_aud_date,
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
   p_column_name := 'PAYEE_REF_ID';
   p_old := :OLD.PAYEE_REF_ID;
   p_new := :NEW.PAYEE_REF_ID;
   pk_steps_aud.ins_pay_aud (p_aud_date,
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
   p_column_name := 'PAYEE_TYPE';
   p_old := :OLD.PAYEE_TYPE;
   p_new := :NEW.PAYEE_TYPE;
   pk_steps_aud.ins_pay_aud (p_aud_date,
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
   p_column_name := 'PAYMENT_TYPE';
   p_old := :OLD.PAYMENT_TYPE;
   p_new := :NEW.PAYMENT_TYPE;
   pk_steps_aud.ins_pay_aud (p_aud_date,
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
   p_column_name := 'OUTSTANDING_AMOUNT';
   p_old := :OLD.OUTSTANDING_AMOUNT;
   p_new := :NEW.OUTSTANDING_AMOUNT;
   pk_steps_aud.ins_pay_aud (p_aud_date,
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
   p_column_name := 'PREV_OUTSTANDING_AMOUNT';
   p_old := :OLD.PREV_OUTSTANDING_AMOUNT;
   p_new := :NEW.PREV_OUTSTANDING_AMOUNT;
   pk_steps_aud.ins_pay_aud (p_aud_date,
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
   pk_steps_aud.ins_pay_aud (p_aud_date,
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
END pay_iud;
/
