DROP TRIGGER SGAS.PAY_PAYMT_IUD;

CREATE OR REPLACE TRIGGER SGAS.PAY_PAYMT_IUD
   AFTER INSERT OR DELETE OR UPDATE OF PAYEE_PAYMENT_ID,
                                       BATCH_REF,
                                       PAYEE_ID,
                                       PAYEE_REF_ID,
                                       ACCOUNT_NAME,
                                       SORT_CODE,
                                       ACCOUNT_NO,
                                       PAYMENT_RUN_DATE,
                                       NET_AMOUNT_DUE,
                                       TOTAL_IN_RUN,
                                       PREV_DEBT,
                                       PAYMENT_METHOD,
                                       PAYMENT_DATE,
                                       RETURNED_DATE,  
                                       CURRENCY,
                                       PAYMENT_STATUS,
                                       PROCESS_DATE,
                                       LAST_UPDATED_BY
ON SGAS.PAYEE_PAYMENT FOR EACH ROW
DECLARE
   p_aud_date       DATE                                  := SYSDATE;
   p_column_name    PAYEE_PAYMENT_aud.column_name%TYPE    := NULL;
   p_table_pkey1    PAYEE_PAYMENT_aud.table_pkey1%TYPE
                                               := :OLD.PAYEE_PAYMENT_ID;
   p_table_pkey2    PAYEE_PAYMENT_aud.table_pkey2%TYPE    := NULL;
   p_table_pkey3    PAYEE_PAYMENT_aud.table_pkey3%TYPE    := NULL;
   p_table_pkey4    PAYEE_PAYMENT_aud.table_pkey4%TYPE    := NULL;
   p_table_pkey5    PAYEE_PAYMENT_aud.table_pkey5%TYPE    := NULL;
   p_old            PAYEE_PAYMENT_aud.OLD%TYPE            := NULL;
   p_new            PAYEE_PAYMENT_aud.NEW%TYPE            := NULL;
   p_action         PAYEE_PAYMENT_aud.action%TYPE         := NULL;
   p_username       PAYEE_PAYMENT_aud.username%TYPE       := :NEW.LAST_UPDATED_BY;
   p_stud_ref_no    PAYEE_PAYMENT_aud.stud_ref_no%TYPE    := NULL;
   p_inst_code      PAYEE_PAYMENT_aud.inst_code%TYPE      := NULL;
   p_session_code   PAYEE_PAYMENT_aud.session_code%TYPE   := NULL;
BEGIN
   IF INSERTING
   THEN
      p_action := 'I';
      p_table_pkey1 := :NEW.payee_payment_id;
   ELSIF UPDATING
   THEN
      p_action := 'U';
   ELSIF DELETING
   THEN
      p_action := 'D';
      p_table_pkey1 := :OLD.payee_payment_id;
      p_username := :OLD.last_updated_by;
   END IF;

   p_column_name := 'PAYEE_PAYMENT_ID';
   p_old := :OLD.payee_payment_id;
   p_new := :NEW.payee_payment_id;
   pk_steps_aud.ins_pay_paymt_aud (p_aud_date,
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
   p_column_name := 'BATCH_REF';
   p_old := :OLD.BATCH_REF;
   p_new := :NEW.BATCH_REF;
   pk_steps_aud.ins_pay_paymt_aud (p_aud_date,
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
   p_column_name := 'PAYEE_ID';
   p_old := :OLD.PAYEE_ID;
   p_new := :NEW.PAYEE_ID;
   pk_steps_aud.ins_pay_paymt_aud (p_aud_date,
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
   pk_steps_aud.ins_pay_paymt_aud (p_aud_date,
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
   p_column_name := 'ACCOUNT_NAME';
   p_old := :OLD.ACCOUNT_NAME;
   p_new := :NEW.ACCOUNT_NAME;
   pk_steps_aud.ins_pay_paymt_aud (p_aud_date,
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
   p_old := :OLD.SORT_CODE;
   p_new := :NEW.SORT_CODE;
   pk_steps_aud.ins_pay_paymt_aud (p_aud_date,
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
   p_old := :OLD.ACCOUNT_NO;
   p_new := :NEW.ACCOUNT_NO;
   pk_steps_aud.ins_pay_paymt_aud (p_aud_date,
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
   p_column_name := 'PAYMENT_RUN_DATE';
   p_old := :OLD.PAYMENT_RUN_DATE;
   p_new := :NEW.PAYMENT_RUN_DATE;
   pk_steps_aud.ins_pay_paymt_aud (p_aud_date,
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
   p_column_name := 'NET_AMOUNT_DUE';
   p_old := :OLD.NET_AMOUNT_DUE;
   p_new := :NEW.NET_AMOUNT_DUE;
   pk_steps_aud.ins_pay_paymt_aud (p_aud_date,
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
   p_column_name := 'TOTAL_IN_RUN';
   p_old := :OLD.TOTAL_IN_RUN;
   p_new := :NEW.TOTAL_IN_RUN;
   pk_steps_aud.ins_pay_paymt_aud (p_aud_date,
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
   p_column_name := 'PREV_DEBT';
   p_old := :OLD.PREV_DEBT;
   p_new := :NEW.PREV_DEBT;
   pk_steps_aud.ins_pay_paymt_aud (p_aud_date,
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
   p_old := :OLD.PAYMENT_METHOD;
   p_new := :NEW.PAYMENT_METHOD;
   pk_steps_aud.ins_pay_paymt_aud (p_aud_date,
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
   p_column_name := 'PAYMENT_DATE';
   p_old := :OLD.PAYMENT_DATE;
   p_new := :NEW.PAYMENT_DATE;
   pk_steps_aud.ins_pay_paymt_aud (p_aud_date,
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
   p_column_name := 'RETURNED_DATE';
   p_old := :OLD.RETURNED_DATE;
   p_new := :NEW.RETURNED_DATE;
   pk_steps_aud.ins_pay_paymt_aud (p_aud_date,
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
   p_column_name := 'CURRENCY';
   p_old := :OLD.CURRENCY;
   p_new := :NEW.CURRENCY;
   pk_steps_aud.ins_pay_paymt_aud (p_aud_date,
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
   p_column_name := 'PAYMENT_STATUS';
   p_old := :OLD.PAYMENT_STATUS;
   p_new := :NEW.PAYMENT_STATUS;
   pk_steps_aud.ins_pay_paymt_aud (p_aud_date,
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
   p_column_name := 'PROCESS_DATE';
   p_old := :OLD.PROCESS_DATE;
   p_new := :NEW.PROCESS_DATE;
   pk_steps_aud.ins_pay_paymt_aud (p_aud_date,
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
   pk_steps_aud.ins_pay_paymt_aud (p_aud_date,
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
   
END pay_paymt_iud;
/
