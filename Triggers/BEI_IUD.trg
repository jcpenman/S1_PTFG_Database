DROP TRIGGER SGAS.BEI_IUD;

CREATE OR REPLACE TRIGGER SGAS.BEI_IUD
   AFTER INSERT OR DELETE OR UPDATE OF income_type,
                                       income_status,
                                       bank_interest,
                                       benefit,
                                       other_income,
                                       nat_saving_interest,
                                       paye_income,
                                       pension,
                                       self_employment,
                                       property,
                                       dividend,
                                       qa_received,
                                       suppress_reminder,
                                       ben_hei_bursary_consent,
                                       working_tax_credit,
                                       employment_support_allowance,
                                       incapacity_benefit,
                                       income_support,
                                       invalidity_benefit,
                                       jobseekers_allowance,
                                       maintenance_payment,
                                       last_updated_by
   ON SGAS.BENEFACTOR_INCOME    FOR EACH ROW
DECLARE
   p_aud_date       DATE                                      := SYSDATE;
   p_column_name    benefactor_income_aud.column_name%TYPE    := NULL;
   p_table_pkey1    benefactor_income_aud.table_pkey1%TYPE
                                                     := TO_CHAR (:OLD.ben_id);
   p_table_pkey2    benefactor_income_aud.table_pkey2%TYPE
                                               := TO_CHAR (:OLD.session_code);
   p_table_pkey3    benefactor_income_aud.table_pkey3%TYPE
                                                          := :OLD.income_type;
   p_table_pkey4    benefactor_income_aud.table_pkey4%TYPE    := NULL;
   p_table_pkey5    benefactor_income_aud.table_pkey5%TYPE    := NULL;
   p_old            benefactor_income_aud.OLD%TYPE            := NULL;
   p_new            benefactor_income_aud.NEW%TYPE            := NULL;
   p_action         benefactor_income_aud.action%TYPE         := NULL;
   p_username       benefactor_income_aud.username%TYPE       := :NEW.LAST_UPDATED_BY;
   p_stud_ref_no    benefactor_income_aud.stud_ref_no%TYPE    := NULL;
   p_inst_code      benefactor_income_aud.inst_code%TYPE      := NULL;
   p_session_code   benefactor_income_aud.session_code%TYPE   := NULL;
BEGIN
   IF INSERTING
   THEN
      p_action := 'I';
      p_table_pkey1 := :NEW.ben_id;
      p_table_pkey2 := :NEW.session_code;
      p_table_pkey3 := :NEW.income_type;
   ELSIF UPDATING
   THEN
      p_action := 'U';
   ELSIF DELETING
   THEN
      p_action := 'D';
      p_table_pkey1 := :OLD.ben_id;
      p_table_pkey2 := :OLD.session_code;
      p_table_pkey3 := :OLD.income_type;
      p_username    := :OLD.last_updated_by;
   END IF;

   p_column_name := 'INCOME_TYPE';
   p_old := :OLD.income_type;
   p_new := :NEW.income_type;
   pk_steps_aud.ins_bei_aud (p_aud_date,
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
   p_column_name := 'INCOME_STATUS';
   p_old := :OLD.income_status;
   p_new := :NEW.income_status;
   pk_steps_aud.ins_bei_aud (p_aud_date,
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
   p_column_name := 'BANK_INTEREST';
   p_old := TO_CHAR (:OLD.bank_interest);
   p_new := TO_CHAR (:NEW.bank_interest);
   pk_steps_aud.ins_bei_aud (p_aud_date,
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
   p_column_name := 'BENEFIT';
   p_old := TO_CHAR (:OLD.benefit);
   p_new := TO_CHAR (:NEW.benefit);
   pk_steps_aud.ins_bei_aud (p_aud_date,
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
   p_column_name := 'OTHER_INCOME';
   p_old := TO_CHAR (:OLD.other_income);
   p_new := TO_CHAR (:NEW.other_income);
   pk_steps_aud.ins_bei_aud (p_aud_date,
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
   p_column_name := 'NAT_SAVING_INTEREST';
   p_old := TO_CHAR (:OLD.nat_saving_interest);
   p_new := TO_CHAR (:NEW.nat_saving_interest);
   pk_steps_aud.ins_bei_aud (p_aud_date,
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
   p_column_name := 'PAYE_INCOME';
   p_old := TO_CHAR (:OLD.paye_income);
   p_new := TO_CHAR (:NEW.paye_income);
   pk_steps_aud.ins_bei_aud (p_aud_date,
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
   p_column_name := 'PENSION';
   p_old := TO_CHAR (:OLD.pension);
   p_new := TO_CHAR (:NEW.pension);
   pk_steps_aud.ins_bei_aud (p_aud_date,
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
   p_column_name := 'SELF_EMPLOYMENT';
   p_old := TO_CHAR (:OLD.self_employment);
   p_new := TO_CHAR (:NEW.self_employment);
   pk_steps_aud.ins_bei_aud (p_aud_date,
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
   p_column_name := 'PROPERTY';
   p_old := TO_CHAR (:OLD.property);
   p_new := TO_CHAR (:NEW.property);
   pk_steps_aud.ins_bei_aud (p_aud_date,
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
   p_column_name := 'DIVIDEND';
   p_old := TO_CHAR (:OLD.dividend);
   p_new := TO_CHAR (:NEW.dividend);
   pk_steps_aud.ins_bei_aud (p_aud_date,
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
   p_column_name := 'QA_RECEIVED';
   p_old := TO_CHAR (:OLD.qa_received);
   p_new := TO_CHAR (:NEW.qa_received);
   pk_steps_aud.ins_bei_aud (p_aud_date,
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
   p_column_name := 'SUPPRESS_REMINDER';
   p_old := TO_CHAR (:OLD.suppress_reminder);
   p_new := TO_CHAR (:NEW.suppress_reminder);
   pk_steps_aud.ins_bei_aud (p_aud_date,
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
   p_column_name := 'BEN_HEI_BURSARY_CONSENT';
   p_old := TO_CHAR (:OLD.ben_hei_bursary_consent);
   p_new := TO_CHAR (:NEW.ben_hei_bursary_consent);
   pk_steps_aud.ins_bei_aud (p_aud_date,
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
   p_column_name := 'WORKING_TAX_CREDIT';
   p_old := :OLD.working_tax_credit;
   p_new := :NEW.working_tax_credit;
   pk_steps_aud.ins_bei_aud (p_aud_date,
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
   p_column_name := 'EMPLOYMENT_SUPPORT_ALLOWANCE';
   p_old := :OLD.employment_support_allowance;
   p_new := :NEW.employment_support_allowance;
   pk_steps_aud.ins_bei_aud (p_aud_date,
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
   p_column_name := 'INCAPACITY_BENEFIT';
   p_old := :OLD.incapacity_benefit;
   p_new := :NEW.incapacity_benefit;
   pk_steps_aud.ins_bei_aud (p_aud_date,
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
   p_column_name := 'INCOME_SUPPORT';
   p_old := :OLD.income_support;
   p_new := :NEW.income_support;
   pk_steps_aud.ins_bei_aud (p_aud_date,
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
   p_column_name := 'IVALIDITY_BENEFIT';
   p_old := :OLD.invalidity_benefit;
   p_new := :NEW.invalidity_benefit;
   pk_steps_aud.ins_bei_aud (p_aud_date,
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
   p_column_name := 'JOBSEEKERS_ALLOWANCE';
   p_old := :OLD.jobseekers_allowance;
   p_new := :NEW.jobseekers_allowance;
   pk_steps_aud.ins_bei_aud (p_aud_date,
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
   p_column_name := 'MAINTENANCE_PAYMENT';
   p_old := :OLD.maintenance_payment;
   p_new := :NEW.maintenance_payment;
   pk_steps_aud.ins_bei_aud (p_aud_date,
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
   pk_steps_aud.ins_bei_aud (p_aud_date,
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
END bei_iud;
/
