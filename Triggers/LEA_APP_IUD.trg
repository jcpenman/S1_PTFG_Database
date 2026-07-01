CREATE OR REPLACE TRIGGER LEA_APP_IUD
AFTER DELETE OR INSERT OR UPDATE
OF LEARNER_APPLICATION_ID
  ,LEARNER_ID
  ,COURSE_ID
  ,COURSE_TYPE_ID
  ,PROVIDER_ID
  ,APPLICATION_STATUS_ID
  ,REJECTION_ID
  ,TOTAL_ANNUAL_INCOME
  ,TOT_ANN_INC_EVID_ID
  ,NO_INCOME
  ,NO_INCOME_EVID_ID
  ,JOB_SEEKERS_ALLOWANCE
  ,JSA_EVID_ID
  ,INCOME_SUPPORT
  ,INC_SUP_EVID_ID
  ,INCAPACITY_BENEFIT
  ,INC_BEN_EVID_ID
  ,CARERS_ALLOWANCE
  ,CARERS_ALLOWANCE_EVID_ID
  ,PENSION_CREDIT
  ,PENSION_CREDIT_EVID_ID
  ,MAX_CHILD_TAX_CREDIT
  ,MAX_CHILD_TAX_CREDIT_EVID_ID
  ,SESSION_YEAR
  ,DATE_APP_RECD
  ,DATE_RECORD_CREATED
  ,DATE_OF_LAST_CALC
  ,COURSE_TITLE
  ,COURSE_START_DATE
  ,LENGTH_OF_COURSE
  ,CURRENT_COURSE_YEAR
  ,COURSE_END_DATE
  ,HELP_WITH_FEES
  ,HELP_AMOUNT
  ,FEE_REQUESTED
  ,PROVIDER_SIGNATURE_PRESENT
  ,ENDORSED_BY
  ,DATE_ENDORSED
  ,STAMPED
  ,LEARNER_SIGNATURE_PRESENT
  ,DATE_SIGNED
  ,FEE_PAID_BACS
  ,PAYMENT_DATE
  ,RECOVER_FEES
  ,DEBT_STATUS
  ,FEE_CALCULATED
  ,COMMENTS_FOR_AWARD_LETTER
  ,AWARD_LETTER_DUPLICATE
  ,NON_ATTENDANCE
  ,DATE_WITHDRAWN
  ,DATE_ACTIONED
  ,LAST_UPDATED_BY
  ,LAST_LETTER_GENERATED
  ,LAL_SENT
  ,LAL_SENT_DATE
  ,AWARD_LETTER_NO
  ,RECALCULATED_FEE
  ,DUP_AWARD_LETTER
ON LEARNER_APPLICATION
REFERENCING NEW AS NEW OLD AS OLD
FOR EACH ROW
DECLARE
   p_aud_date      DATE                                       := SYSDATE;
   p_column_name   learner_application_aud.column_name%TYPE   := NULL;
   p_primary_key   learner_application_aud.primary_key%TYPE
                                               := :OLD.learner_application_id;
   p_old           learner_application_aud.OLD%TYPE           := NULL;
   p_new           learner_application_aud.NEW%TYPE           := NULL;
   p_action        learner_application_aud.action%TYPE        := NULL;
   p_username      learner_application_aud.username%TYPE      := :NEW.last_updated_by;
   p_learner_id    learner.learner_id%TYPE                 := :OLD.learner_id;
   p_table_name    VARCHAR2 (32)                     := 'LEARNER_APPLICATION';
   v_updated       VARCHAR2 (1)                               := 'N';
BEGIN
   IF DELETING
   THEN
      p_action := 'D';
      p_username := :OLD.last_updated_by;
   ELSIF INSERTING
   THEN
      p_action := 'I';
      p_primary_key := :NEW.learner_application_id;
      p_learner_id := :NEW.learner_id;
   ELSIF UPDATING
   THEN
      p_action := 'U';
   END IF;

   p_column_name := 'LEARNER_APPLICATION_ID';
   p_old := :OLD.learner_application_id;
   p_new := :NEW.learner_application_id;
   pk_pop_aud.ins_lea_app_aud (p_aud_date,
                               p_column_name,
                               p_primary_key,
                               p_old,
                               p_new,
                               p_action,
                               p_username
                              );
   p_column_name := 'LEARNER_ID';
   p_old := :OLD.learner_id;
   p_new := :NEW.learner_id;
   pk_pop_aud.ins_lea_app_aud (p_aud_date,
                               p_column_name,
                               p_primary_key,
                               p_old,
                               p_new,
                               p_action,
                               p_username
                              );
   p_column_name := 'COURSE_ID';
   p_old := :OLD.course_id;
   p_new := :NEW.course_id;
   pk_pop_aud.ins_lea_app_aud (p_aud_date,
                               p_column_name,
                               p_primary_key,
                               p_old,
                               p_new,
                               p_action,
                               p_username
                              );
   p_column_name := 'COURSE_TYPE_ID';
   p_old := :OLD.course_type_id;
   p_new := :NEW.course_type_id;
   pk_pop_aud.ins_lea_app_aud (p_aud_date,
                               p_column_name,
                               p_primary_key,
                               p_old,
                               p_new,
                               p_action,
                               p_username
                              );
   p_column_name := 'PROVIDER_ID';
   p_old := :OLD.provider_id;
   p_new := :NEW.provider_id;
   pk_pop_aud.ins_lea_app_aud (p_aud_date,
                               p_column_name,
                               p_primary_key,
                               p_old,
                               p_new,
                               p_action,
                               p_username
                              );
   p_column_name := 'APPLICATION_STATUS_ID';
   p_old := :OLD.application_status_id;
   p_new := :NEW.application_status_id;
   pk_pop_aud.ins_lea_app_aud (p_aud_date,
                               p_column_name,
                               p_primary_key,
                               p_old,
                               p_new,
                               p_action,
                               p_username
                              );
   p_column_name := 'REJECTION_ID';
   p_old := :OLD.rejection_id;
   p_new := :NEW.rejection_id;
   pk_pop_aud.ins_lea_app_aud (p_aud_date,
                               p_column_name,
                               p_primary_key,
                               p_old,
                               p_new,
                               p_action,
                               p_username
                              );
   p_column_name := 'TOTAL_ANNUAL_INCOME';
   p_old := :OLD.total_annual_income;
   p_new := :NEW.total_annual_income;
   pk_pop_aud.ins_lea_app_aud (p_aud_date,
                               p_column_name,
                               p_primary_key,
                               p_old,
                               p_new,
                               p_action,
                               p_username
                              );
   p_column_name := 'TOT_ANN_INC_EVID_ID';
   p_old := :OLD.tot_ann_inc_evid_id;
   p_new := :NEW.tot_ann_inc_evid_id;
   pk_pop_aud.ins_lea_app_aud (p_aud_date,
                               p_column_name,
                               p_primary_key,
                               p_old,
                               p_new,
                               p_action,
                               p_username
                              );
   p_column_name := 'NO_INCOME';
   p_old := :OLD.no_income;
   p_new := :NEW.no_income;
   pk_pop_aud.ins_lea_app_aud (p_aud_date,
                               p_column_name,
                               p_primary_key,
                               p_old,
                               p_new,
                               p_action,
                               p_username
                              );
   p_column_name := 'NO_INCOME_EVID_ID';
   p_old := :OLD.no_income_evid_id;
   p_new := :NEW.no_income_evid_id;
   pk_pop_aud.ins_lea_app_aud (p_aud_date,
                               p_column_name,
                               p_primary_key,
                               p_old,
                               p_new,
                               p_action,
                               p_username
                              );
   p_column_name := 'JOB_SEEKERS_ALLOWANCE';
   p_old := :OLD.job_seekers_allowance;
   p_new := :NEW.job_seekers_allowance;
   pk_pop_aud.ins_lea_app_aud (p_aud_date,
                               p_column_name,
                               p_primary_key,
                               p_old,
                               p_new,
                               p_action,
                               p_username
                              );
   p_column_name := 'JSA_EVID_ID';
   p_old := :OLD.jsa_evid_id;
   p_new := :NEW.jsa_evid_id;
   pk_pop_aud.ins_lea_app_aud (p_aud_date,
                               p_column_name,
                               p_primary_key,
                               p_old,
                               p_new,
                               p_action,
                               p_username
                              );
   p_column_name := 'INCOME_SUPPORT';
   p_old := :OLD.income_support;
   p_new := :NEW.income_support;
   pk_pop_aud.ins_lea_app_aud (p_aud_date,
                               p_column_name,
                               p_primary_key,
                               p_old,
                               p_new,
                               p_action,
                               p_username
                              );
   p_column_name := 'INC_SUP_EVID_ID';
   p_old := :OLD.inc_sup_evid_id;
   p_new := :NEW.inc_sup_evid_id;
   pk_pop_aud.ins_lea_app_aud (p_aud_date,
                               p_column_name,
                               p_primary_key,
                               p_old,
                               p_new,
                               p_action,
                               p_username
                              );
   p_column_name := 'INCAPACITY_BENEFIT';
   p_old := :OLD.incapacity_benefit;
   p_new := :NEW.incapacity_benefit;
   pk_pop_aud.ins_lea_app_aud (p_aud_date,
                               p_column_name,
                               p_primary_key,
                               p_old,
                               p_new,
                               p_action,
                               p_username
                              );
   p_column_name := 'INC_BEN_EVID_ID';
   p_old := :OLD.inc_ben_evid_id;
   p_new := :NEW.inc_ben_evid_id;
   pk_pop_aud.ins_lea_app_aud (p_aud_date,
                               p_column_name,
                               p_primary_key,
                               p_old,
                               p_new,
                               p_action,
                               p_username
                              );
   p_column_name := 'CARERS_ALLOWANCE';
   p_old := :OLD.carers_allowance;
   p_new := :NEW.carers_allowance;
   pk_pop_aud.ins_lea_app_aud (p_aud_date,
                               p_column_name,
                               p_primary_key,
                               p_old,
                               p_new,
                               p_action,
                               p_username
                              );
   p_column_name := 'CARERS_ALLOWANCE_EVID_ID';
   p_old := :OLD.carers_allowance_evid_id;
   p_new := :NEW.carers_allowance_evid_id;
   pk_pop_aud.ins_lea_app_aud (p_aud_date,
                               p_column_name,
                               p_primary_key,
                               p_old,
                               p_new,
                               p_action,
                               p_username
                              );
   p_column_name := 'PENSION_CREDIT';
   p_old := :OLD.pension_credit;
   p_new := :NEW.pension_credit;
   pk_pop_aud.ins_lea_app_aud (p_aud_date,
                               p_column_name,
                               p_primary_key,
                               p_old,
                               p_new,
                               p_action,
                               p_username
                              );
   p_column_name := 'PENSION_CREDIT_EVID_ID';
   p_old := :OLD.pension_credit_evid_id;
   p_new := :NEW.pension_credit_evid_id;
   pk_pop_aud.ins_lea_app_aud (p_aud_date,
                               p_column_name,
                               p_primary_key,
                               p_old,
                               p_new,
                               p_action,
                               p_username
                              );
   p_column_name := 'MAX_CHILD_TAX_CREDIT';
   p_old := :OLD.max_child_tax_credit;
   p_new := :NEW.max_child_tax_credit;
   pk_pop_aud.ins_lea_app_aud (p_aud_date,
                               p_column_name,
                               p_primary_key,
                               p_old,
                               p_new,
                               p_action,
                               p_username
                              );
   p_column_name := 'MAX_CHILD_TAX_CREDIT_EVID_ID';
   p_old := :OLD.max_child_tax_credit_evid_id;
   p_new := :NEW.max_child_tax_credit_evid_id;
   pk_pop_aud.ins_lea_app_aud (p_aud_date,
                               p_column_name,
                               p_primary_key,
                               p_old,
                               p_new,
                               p_action,
                               p_username
                              );
   p_column_name := 'SESSION_YEAR';
   p_old := :OLD.session_year;
   p_new := :NEW.session_year;
   pk_pop_aud.ins_lea_app_aud (p_aud_date,
                               p_column_name,
                               p_primary_key,
                               p_old,
                               p_new,
                               p_action,
                               p_username
                              );
   p_column_name := 'DATE_APP_RECD';
   p_old := :OLD.date_app_recd;
   p_new := :NEW.date_app_recd;
   pk_pop_aud.ins_lea_app_aud (p_aud_date,
                               p_column_name,
                               p_primary_key,
                               p_old,
                               p_new,
                               p_action,
                               p_username
                              );
   p_column_name := 'DATE_RECORD_CREATED';
   p_old := :OLD.date_record_created;
   p_new := :NEW.date_record_created;
   pk_pop_aud.ins_lea_app_aud (p_aud_date,
                               p_column_name,
                               p_primary_key,
                               p_old,
                               p_new,
                               p_action,
                               p_username
                              );
   p_column_name := 'DATE_OF_LAST_CALC';
   p_old := :OLD.date_of_last_calc;
   p_new := :NEW.date_of_last_calc;
   pk_pop_aud.ins_lea_app_aud (p_aud_date,
                               p_column_name,
                               p_primary_key,
                               p_old,
                               p_new,
                               p_action,
                               p_username
                              );
   p_column_name := 'COURSE_TITLE';
   p_old := :OLD.course_title;
   p_new := :NEW.course_title;
   pk_pop_aud.ins_lea_app_aud (p_aud_date,
                               p_column_name,
                               p_primary_key,
                               p_old,
                               p_new,
                               p_action,
                               p_username
                              );
   p_column_name := 'COURSE_START_DATE';
   p_old := :OLD.course_start_date;
   p_new := :NEW.course_start_date;
   pk_pop_aud.ins_lea_app_aud (p_aud_date,
                               p_column_name,
                               p_primary_key,
                               p_old,
                               p_new,
                               p_action,
                               p_username
                              );
   p_column_name := 'LENGTH_OF_COURSE';
   p_old := :OLD.length_of_course;
   p_new := :NEW.length_of_course;
   pk_pop_aud.ins_lea_app_aud (p_aud_date,
                               p_column_name,
                               p_primary_key,
                               p_old,
                               p_new,
                               p_action,
                               p_username
                              );
   p_column_name := 'CURRENT_COURSE_YEAR';
   p_old := :OLD.current_course_year;
   p_new := :NEW.current_course_year;
   pk_pop_aud.ins_lea_app_aud (p_aud_date,
                               p_column_name,
                               p_primary_key,
                               p_old,
                               p_new,
                               p_action,
                               p_username
                              );
   p_column_name := 'COURSE_END_DATE';
   p_old := :OLD.course_end_date;
   p_new := :NEW.course_end_date;
   pk_pop_aud.ins_lea_app_aud (p_aud_date,
                               p_column_name,
                               p_primary_key,
                               p_old,
                               p_new,
                               p_action,
                               p_username
                              );
   p_column_name := 'HELP_WITH_FEES';
   p_old := :OLD.help_with_fees;
   p_new := :NEW.help_with_fees;
   pk_pop_aud.ins_lea_app_aud (p_aud_date,
                               p_column_name,
                               p_primary_key,
                               p_old,
                               p_new,
                               p_action,
                               p_username
                              );
   p_column_name := 'HELP_AMOUNT';
   p_old := :OLD.help_amount;
   p_new := :NEW.help_amount;
   pk_pop_aud.ins_lea_app_aud (p_aud_date,
                               p_column_name,
                               p_primary_key,
                               p_old,
                               p_new,
                               p_action,
                               p_username
                              );
   p_column_name := 'FEE_REQUESTED';
   p_old := :OLD.fee_requested;
   p_new := :NEW.fee_requested;
   pk_pop_aud.ins_lea_app_aud (p_aud_date,
                               p_column_name,
                               p_primary_key,
                               p_old,
                               p_new,
                               p_action,
                               p_username
                              );
   p_column_name := 'PROVIDER_SIGNATURE_PRESENT';
   p_old := :OLD.provider_signature_present;
   p_new := :NEW.provider_signature_present;
   pk_pop_aud.ins_lea_app_aud (p_aud_date,
                               p_column_name,
                               p_primary_key,
                               p_old,
                               p_new,
                               p_action,
                               p_username
                              );
   p_column_name := 'ENDORSED_BY';
   p_old := :OLD.endorsed_by;
   p_new := :NEW.endorsed_by;
   pk_pop_aud.ins_lea_app_aud (p_aud_date,
                               p_column_name,
                               p_primary_key,
                               p_old,
                               p_new,
                               p_action,
                               p_username
                              );
   p_column_name := 'DATE_ENDORSED';
   p_old := :OLD.date_endorsed;
   p_new := :NEW.date_endorsed;
   pk_pop_aud.ins_lea_app_aud (p_aud_date,
                               p_column_name,
                               p_primary_key,
                               p_old,
                               p_new,
                               p_action,
                               p_username
                              );
   p_column_name := 'STAMPED';
   p_old := :OLD.stamped;
   p_new := :NEW.stamped;
   pk_pop_aud.ins_lea_app_aud (p_aud_date,
                               p_column_name,
                               p_primary_key,
                               p_old,
                               p_new,
                               p_action,
                               p_username
                              );
   p_column_name := 'LEARNER_SIGNATURE_PRESENT';
   p_old := :OLD.learner_signature_present;
   p_new := :NEW.learner_signature_present;
   pk_pop_aud.ins_lea_app_aud (p_aud_date,
                               p_column_name,
                               p_primary_key,
                               p_old,
                               p_new,
                               p_action,
                               p_username
                              );
   p_column_name := 'DATE_SIGNED';
   p_old := :OLD.date_signed;
   p_new := :NEW.date_signed;
   pk_pop_aud.ins_lea_app_aud (p_aud_date,
                               p_column_name,
                               p_primary_key,
                               p_old,
                               p_new,
                               p_action,
                               p_username
                              );
   p_column_name := 'FEE_PAID_BACS';
   p_old := :OLD.fee_paid_bacs;
   p_new := :NEW.fee_paid_bacs;
   pk_pop_aud.ins_lea_app_aud (p_aud_date,
                               p_column_name,
                               p_primary_key,
                               p_old,
                               p_new,
                               p_action,
                               p_username
                              );
   p_column_name := 'PAYMENT_DATE';
   p_old := :OLD.payment_date;
   p_new := :NEW.payment_date;
   pk_pop_aud.ins_lea_app_aud (p_aud_date,
                               p_column_name,
                               p_primary_key,
                               p_old,
                               p_new,
                               p_action,
                               p_username
                              );
   p_column_name := 'RECOVER_FEES';
   p_old := :OLD.recover_fees;
   p_new := :NEW.recover_fees;
   pk_pop_aud.ins_lea_app_aud (p_aud_date,
                               p_column_name,
                               p_primary_key,
                               p_old,
                               p_new,
                               p_action,
                               p_username
                              );
   p_column_name := 'DEBT_STATUS';
   p_old := :OLD.debt_status;
   p_new := :NEW.debt_status;
   pk_pop_aud.ins_lea_app_aud (p_aud_date,
                               p_column_name,
                               p_primary_key,
                               p_old,
                               p_new,
                               p_action,
                               p_username
                              );
   p_column_name := 'FEE_CALCULATED';
   p_old := :OLD.fee_calculated;
   p_new := :NEW.fee_calculated;
   pk_pop_aud.ins_lea_app_aud (p_aud_date,
                               p_column_name,
                               p_primary_key,
                               p_old,
                               p_new,
                               p_action,
                               p_username
                              );
   p_column_name := 'LAST_LETTER_GENERATED';
   p_old := :OLD.last_letter_generated;
   p_new := :NEW.last_letter_generated;
   pk_pop_aud.ins_lea_app_aud (p_aud_date,
                               p_column_name,
                               p_primary_key,
                               p_old,
                               p_new,
                               p_action,
                               p_username
                              );
   p_column_name := 'COMMENTS_FOR_AWARD_LETTER';
   p_old := :OLD.comments_for_award_letter;
   p_new := :NEW.comments_for_award_letter;
   pk_pop_aud.ins_lea_app_aud (p_aud_date,
                               p_column_name,
                               p_primary_key,
                               p_old,
                               p_new,
                               p_action,
                               p_username
                              );
   p_column_name := 'AWARD_LETTER_DUPLICATE';
   p_old := :OLD.award_letter_duplicate;
   p_new := :NEW.award_letter_duplicate;
   pk_pop_aud.ins_lea_app_aud (p_aud_date,
                               p_column_name,
                               p_primary_key,
                               p_old,
                               p_new,
                               p_action,
                               p_username
                              );
   p_column_name := 'NON_ATTENDANCE';
   p_old := :OLD.non_attendance;
   p_new := :NEW.non_attendance;
   pk_pop_aud.ins_lea_app_aud (p_aud_date,
                               p_column_name,
                               p_primary_key,
                               p_old,
                               p_new,
                               p_action,
                               p_username
                              );
   p_column_name := 'DATE_WITHDRAWN';
   p_old := :OLD.date_withdrawn;
   p_new := :NEW.date_withdrawn;
   pk_pop_aud.ins_lea_app_aud (p_aud_date,
                               p_column_name,
                               p_primary_key,
                               p_old,
                               p_new,
                               p_action,
                               p_username
                              );
   p_column_name := 'DATE_ACTIONED';
   p_old := :OLD.date_actioned;
   p_new := :NEW.date_actioned;
   pk_pop_aud.ins_lea_app_aud (p_aud_date,
                               p_column_name,
                               p_primary_key,
                               p_old,
                               p_new,
                               p_action,
                               p_username
                              );
   p_column_name := 'LAST_UPDATED_BY';
   p_old := :OLD.last_updated_by;
   p_new := :NEW.last_updated_by;
   pk_pop_aud.ins_lea_app_aud (p_aud_date,
                               p_column_name,
                               p_primary_key,
                               p_old,
                               p_new,
                               p_action,
                               p_username
                              );
   p_column_name := 'LAL_SENT';
   p_old := :OLD.lal_sent;
   p_new := :NEW.lal_sent;
   pk_pop_aud.ins_lea_app_aud (p_aud_date,
                               p_column_name,
                               p_primary_key,
                               p_old,
                               p_new,
                               p_action,
                               p_username
                              );
   p_column_name := 'LAL_SENT_DATE';
   p_old := :OLD.lal_sent_date;
   p_new := :NEW.lal_sent_date;
   pk_pop_aud.ins_lea_app_aud (p_aud_date,
                               p_column_name,
                               p_primary_key,
                               p_old,
                               p_new,
                               p_action,
                               p_username
                              );      
   p_column_name := 'AWARD_LETTER_NO';
   p_old := :OLD.award_letter_no;
   p_new := :NEW.award_letter_no;
   pk_pop_aud.ins_lea_app_aud (p_aud_date,
                               p_column_name,
                               p_primary_key,
                               p_old,
                               p_new,
                               p_action,
                               p_username
                              );   
   p_column_name := 'RECALCULATED_FEE';
   p_old := :OLD.recalculated_fee;
   p_new := :NEW.recalculated_fee;
   pk_pop_aud.ins_lea_app_aud (p_aud_date,
                               p_column_name,
                               p_primary_key,
                               p_old,
                               p_new,
                               p_action,
                               p_username
                              );   
   p_column_name := 'DUP_AWARD_LETTER';
   p_old := :OLD.dup_award_letter;
   p_new := :NEW.dup_award_letter;
   pk_pop_aud.ins_lea_app_aud (p_aud_date,
                               p_column_name,
                               p_primary_key,
                               p_old,
                               p_new,
                               p_action,
                               p_username
                              );                                                                                 
END lea_app_iud;
/