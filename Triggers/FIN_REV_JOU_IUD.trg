DROP TRIGGER SGAS.FIN_REV_JOU_IUD;

CREATE OR REPLACE TRIGGER SGAS.FIN_REV_JOU_IUD
   AFTER INSERT OR DELETE OR UPDATE OF JOURNAL_ID,
                                       JOURNAL_TYPE,
                                       CUSTOMER,
                                       DEBIT_VALUE,
                                       CREDIT_VALUE,
                                       AWARD_TYPE,
                                       REASON,
                                       BATCH_DATE,
                                       BATCH_REFERENCE,
                                       LAST_UPDATED_BY         
ON SGAS.FINANCE_REVERSAL_JOURNAL FOR EACH ROW
DECLARE
   p_aud_date       DATE                                  := SYSDATE;
   p_column_name    FINANCE_REVERSAL_JOURNAL_aud.column_name%TYPE    := NULL;
   p_table_pkey1    FINANCE_REVERSAL_JOURNAL_aud.table_pkey1%TYPE
                                               := :OLD.JOURNAL_ID;
   p_table_pkey2    FINANCE_REVERSAL_JOURNAL_aud.table_pkey2%TYPE    := NULL;
   p_table_pkey3    FINANCE_REVERSAL_JOURNAL_aud.table_pkey3%TYPE    := NULL;
   p_table_pkey4    FINANCE_REVERSAL_JOURNAL_aud.table_pkey4%TYPE    := NULL;
   p_table_pkey5    FINANCE_REVERSAL_JOURNAL_aud.table_pkey5%TYPE    := NULL;
   p_old            FINANCE_REVERSAL_JOURNAL_aud.OLD%TYPE            := NULL;
   p_new            FINANCE_REVERSAL_JOURNAL_aud.NEW%TYPE            := NULL;
   p_action         FINANCE_REVERSAL_JOURNAL_aud.action%TYPE         := NULL;
   p_username       FINANCE_REVERSAL_JOURNAL_aud.username%TYPE       := :NEW.LAST_UPDATED_BY;
   p_stud_ref_no    FINANCE_REVERSAL_JOURNAL_aud.stud_ref_no%TYPE    := NULL;
   p_inst_code      FINANCE_REVERSAL_JOURNAL_aud.inst_code%TYPE      := NULL;
   p_session_code   FINANCE_REVERSAL_JOURNAL_aud.session_code%TYPE   := NULL;
BEGIN
   IF INSERTING
   THEN
      p_action := 'I';
      p_table_pkey1 := :NEW.JOURNAL_ID;
   ELSIF UPDATING
   THEN
      p_action := 'U';
   ELSIF DELETING
   THEN
      p_action := 'D';
      p_table_pkey1 := :OLD.JOURNAL_ID;
      p_username := :OLD.LAST_UPDATED_BY;
   END IF;

   p_column_name := 'JOURNAL_ID';
   p_old := :OLD.JOURNAL_ID;
   p_new := :NEW.JOURNAL_ID;
   pk_steps_aud.ins_fin_rev_jou_aud (p_aud_date,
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
   p_column_name := 'JOURNAL_TYPE';
   p_old := :OLD.JOURNAL_TYPE;
   p_new := :NEW.JOURNAL_TYPE;
   pk_steps_aud.ins_fin_rev_jou_aud (p_aud_date,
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
   p_column_name := 'CUSTOMER';
   p_old := :OLD.CUSTOMER;
   p_new := :NEW.CUSTOMER;
   pk_steps_aud.ins_fin_rev_jou_aud (p_aud_date,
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
   p_column_name := 'DEBIT_VALUE';
   p_old := :OLD.DEBIT_VALUE;
   p_new := :NEW.DEBIT_VALUE;
   pk_steps_aud.ins_fin_rev_jou_aud (p_aud_date,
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
   p_column_name := 'CREDIT_VALUE';
   p_old := :OLD.CREDIT_VALUE;
   p_new := :NEW.CREDIT_VALUE;
   pk_steps_aud.ins_fin_rev_jou_aud (p_aud_date,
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
   p_column_name := 'AWARD_TYPE';
   p_old := :OLD.AWARD_TYPE;
   p_new := :NEW.AWARD_TYPE;
   pk_steps_aud.ins_fin_rev_jou_aud (p_aud_date,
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
   p_column_name := 'REASON';
   p_old := :OLD.REASON;
   p_new := :NEW.REASON;
   pk_steps_aud.ins_fin_rev_jou_aud (p_aud_date,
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
   pk_steps_aud.ins_fin_rev_jou_aud (p_aud_date,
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
   p_column_name := 'BATCH_REFERENCE';
   p_old := :OLD.BATCH_REFERENCE;
   p_new := :NEW.BATCH_REFERENCE;
   pk_steps_aud.ins_fin_rev_jou_aud (p_aud_date,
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
   pk_steps_aud.ins_fin_rev_jou_aud (p_aud_date,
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
      
END fin_rev_jou_iud;
/
