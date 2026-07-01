DROP TRIGGER SGAS.FPD_IUD;

CREATE OR REPLACE TRIGGER SGAS.FPD_IUD
   AFTER INSERT OR DELETE OR UPDATE OF fee_payment_date_id, pay_date, last_updated_by
   ON SGAS.FEE_PAYMENT_DATE
   FOR EACH ROW
DECLARE
   p_aud_date       DATE                                     := SYSDATE;
   p_column_name    fee_payment_date_aud.column_name%TYPE    := NULL;
   p_table_pkey1    fee_payment_date_aud.table_pkey1%TYPE := :OLD.fee_payment_date_id;
   p_table_pkey2    fee_payment_date_aud.table_pkey2%TYPE    := NULL;
   p_table_pkey3    fee_payment_date_aud.table_pkey3%TYPE    := NULL;
   p_table_pkey4    fee_payment_date_aud.table_pkey4%TYPE    := NULL;
   p_table_pkey5    fee_payment_date_aud.table_pkey5%TYPE    := NULL;
   p_old            fee_payment_date_aud.OLD%TYPE            := NULL;
   p_new            fee_payment_date_aud.NEW%TYPE            := NULL;
   p_action         fee_payment_date_aud.action%TYPE         := NULL;
   p_username       fee_payment_date_aud.username%TYPE       := :NEW.LAST_UPDATED_BY;
   p_stud_ref_no    fee_payment_date_aud.stud_ref_no%TYPE    := NULL;
   p_inst_code      fee_payment_date_aud.inst_code%TYPE      := NULL;
   p_session_code   fee_payment_date_aud.session_code%TYPE   := NULL;
BEGIN
   IF INSERTING
   THEN
      p_action := 'I';
      p_table_pkey1 := :NEW.fee_payment_date_id;
   ELSIF UPDATING
   THEN
      p_action := 'U';
   ELSIF DELETING
   THEN
      p_action := 'D';
      p_table_pkey1 := :OLD.fee_payment_date_id;
      p_username := :OLD.last_updated_by;
   END IF;

   p_column_name := 'FEE_PAYMENT_DATE_ID';
   p_old := :OLD.fee_payment_date_id;
   p_new := :NEW.fee_payment_date_id;
   pk_steps_aud.ins_fpd_aud (p_aud_date,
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
   
   p_column_name := 'PAY_DATE';
   p_old := :OLD.pay_date;
   p_new := :NEW.pay_date;
   pk_steps_aud.ins_fpd_aud (p_aud_date,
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
   pk_steps_aud.ins_fpd_aud (p_aud_date,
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
END fpd_iud;
/
