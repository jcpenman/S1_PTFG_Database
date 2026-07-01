DROP TRIGGER SGAS.DSA_PAY_IUD;

CREATE OR REPLACE TRIGGER SGAS.DSA_PAY_IUD
   AFTER INSERT OR DELETE OR UPDATE OF ID,
                                       AWARD_INSTALMENT_ID,
                                       DSA_ALLOWANCE_ID,     
                                       PAYEE_TYPE,             
                                       PAYEE_ID,             
                                       AMOUNT,           
                                       PAYMENT_METHOD_ID,                                           
                                       BATCH_DATE,           
                                       PROCESS_DATE,         
                                       DSA_PAYMENT_STATUS_ID, 
                                       PAYMENT_TYPE,         
                                       BATCH_REF,            
                                       RE_ISSUE_FLAG,
                                       LAST_UPDATED_BY 
ON SGAS.DSA_PAYMENT FOR EACH ROW
DECLARE
   p_aud_date       DATE                                        := SYSDATE;
   p_column_name    DSA_PAYMENT_aud.column_name%TYPE    := NULL;
   p_table_pkey1    DSA_PAYMENT_aud.table_pkey1%TYPE
                                               := :OLD.ID;
   p_table_pkey2    DSA_PAYMENT_aud.table_pkey2%TYPE    := NULL;
   p_table_pkey3    DSA_PAYMENT_aud.table_pkey3%TYPE    := NULL;
   p_table_pkey4    DSA_PAYMENT_aud.table_pkey4%TYPE    := NULL;
   p_table_pkey5    DSA_PAYMENT_aud.table_pkey5%TYPE    := NULL;
   p_old            DSA_PAYMENT_aud.OLD%TYPE            := NULL;
   p_new            DSA_PAYMENT_aud.NEW%TYPE            := NULL;
   p_action         DSA_PAYMENT_aud.action%TYPE         := NULL;
   p_username       DSA_PAYMENT_aud.username%TYPE       := :NEW.LAST_UPDATED_BY;
   p_stud_ref_no    DSA_PAYMENT_aud.stud_ref_no%TYPE    := NULL;
   p_inst_code      DSA_PAYMENT_aud.inst_code%TYPE      := NULL;
   p_session_code   DSA_PAYMENT_aud.session_code%TYPE   := NULL;
BEGIN
   IF INSERTING
   THEN
      p_action := 'I';
      p_table_pkey1 := :NEW.id;
   ELSIF UPDATING
   THEN
      p_action := 'U';
   ELSIF DELETING
   THEN
      p_action := 'D';
      p_table_pkey1 := :OLD.id;
      p_username := :OLD.LAST_UPDATED_BY;
   END IF;

   p_column_name := 'ID';
   p_old := :OLD.id;
   p_new := :NEW.id;
   pk_steps_aud.ins_DSA_PAY_aud (p_aud_date,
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
   p_column_name := 'AWARD_INSTALMENT_ID';
   p_old := :OLD.AWARD_INSTALMENT_ID;
   p_new := :NEW.AWARD_INSTALMENT_ID;
   pk_steps_aud.ins_DSA_PAY_aud (p_aud_date,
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
   p_column_name := 'DSA_ALLOWANCE_ID';
   p_old := :OLD.DSA_ALLOWANCE_ID;
   p_new := :NEW.DSA_ALLOWANCE_ID;
   pk_steps_aud.ins_DSA_PAY_aud (p_aud_date,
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
   pk_steps_aud.ins_DSA_PAY_aud (p_aud_date,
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
   p_column_name := 'AMOUNT';
   p_old := :OLD.AMOUNT;
   p_new := :NEW.AMOUNT;
   pk_steps_aud.ins_DSA_PAY_aud (p_aud_date,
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
   p_column_name := 'PAYMENT_METHOD_ID';
   p_old := :OLD.PAYMENT_METHOD_ID;
   p_new := :NEW.PAYMENT_METHOD_ID;
   pk_steps_aud.ins_DSA_PAY_aud (p_aud_date,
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
   p_column_name := 'BATCH_DATE';
   p_old := :OLD.BATCH_DATE;
   p_new := :NEW.BATCH_DATE;
   pk_steps_aud.ins_DSA_PAY_aud (p_aud_date,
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
   pk_steps_aud.ins_DSA_PAY_aud (p_aud_date,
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
   p_column_name := 'DSA_PAYMENT_STATUS_ID';
   p_old := :OLD.DSA_PAYMENT_STATUS_ID;
   p_new := :NEW.DSA_PAYMENT_STATUS_ID;
   pk_steps_aud.ins_DSA_PAY_aud (p_aud_date,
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
   pk_steps_aud.ins_DSA_PAY_aud (p_aud_date,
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
   pk_steps_aud.ins_DSA_PAY_aud (p_aud_date,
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
   p_column_name := 'RE_ISSUE_FLAG';
   p_old := :OLD.RE_ISSUE_FLAG;
   p_new := :NEW.RE_ISSUE_FLAG;
   pk_steps_aud.ins_DSA_PAY_aud (p_aud_date,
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
   p_column_name := 'AMOUNT_RATE';
   p_old := :OLD.AMOUNT_RATE;
   p_new := :NEW.AMOUNT_RATE;
   pk_steps_aud.ins_DSA_PAY_aud (p_aud_date,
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
   p_column_name := 'REFERENCE';
   p_old := :OLD.REFERENCE;
   p_new := :NEW.REFERENCE;
   pk_steps_aud.ins_DSA_PAY_aud (p_aud_date,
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
   p_column_name := 'PERIOD_START_DATE';
   p_old := :OLD.PERIOD_START_DATE;
   p_new := :NEW.PERIOD_START_DATE;
   pk_steps_aud.ins_DSA_PAY_aud (p_aud_date,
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
   p_column_name := 'PERIOD_END_DATE';
   p_old := :OLD.PERIOD_END_DATE;
   p_new := :NEW.PERIOD_END_DATE;
   pk_steps_aud.ins_DSA_PAY_aud (p_aud_date,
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
   p_column_name := 'RECEIPT_REQUIRED';
   p_old := :OLD.RECEIPT_REQUIRED;
   p_new := :NEW.RECEIPT_REQUIRED;
   pk_steps_aud.ins_DSA_PAY_aud (p_aud_date,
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
   p_column_name := 'RECEIPT_RECEIVED';
   p_old := :OLD.RECEIPT_RECEIVED;
   p_new := :NEW.RECEIPT_RECEIVED;
   pk_steps_aud.ins_DSA_PAY_aud (p_aud_date,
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
   p_column_name := 'RECEIPT_AMOUNT';
   p_old := :OLD.RECEIPT_AMOUNT;
   p_new := :NEW.RECEIPT_AMOUNT;
   pk_steps_aud.ins_DSA_PAY_aud (p_aud_date,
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
   p_column_name := 'INVOICE_REF';
   p_old := :OLD.INVOICE_REF;
   p_new := :NEW.INVOICE_REF;
   pk_steps_aud.ins_DSA_PAY_aud (p_aud_date,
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
   p_column_name := 'NOTES';
   p_old := :OLD.NOTES;
   p_new := :NEW.NOTES;
   pk_steps_aud.ins_DSA_PAY_aud (p_aud_date,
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
   pk_steps_aud.ins_DSA_PAY_aud (p_aud_date,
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
END DSA_PAY_iud;
/
