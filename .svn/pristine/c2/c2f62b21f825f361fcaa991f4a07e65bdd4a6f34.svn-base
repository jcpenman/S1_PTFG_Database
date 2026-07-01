DROP TRIGGER SGAS.AW_IUD;

CREATE OR REPLACE TRIGGER SGAS.AW_IUD
   AFTER INSERT OR DELETE OR UPDATE OF non_tuition_fee_id,
                                       amount,
                                       net_amount,
                                       contrib_amount,
                                       recovered_amount,
                                       travel_award_type,
                                       unclaimed_fee_loan,
                                       award_type_descript,
                                       last_updated_by
   ON SGAS.AWARD    FOR EACH ROW
DECLARE
   p_aud_date            DATE                           := SYSDATE;
   p_column_name         award_aud.column_name%TYPE     := NULL;
   p_table_pkey1         award_aud.table_pkey1%TYPE     := :OLD.award_id;
   p_table_pkey2         award_aud.table_pkey2%TYPE     := NULL;
   p_table_pkey3         award_aud.table_pkey3%TYPE     := NULL;
   p_table_pkey4         award_aud.table_pkey4%TYPE     := NULL;
   p_table_pkey5         award_aud.table_pkey5%TYPE     := NULL;
   p_old                 award_aud.OLD%TYPE             := NULL;
   p_new                 award_aud.NEW%TYPE             := NULL;
   p_action              award_aud.action%TYPE          := NULL;
   p_username            award_aud.username%TYPE        := :NEW.LAST_UPDATED_BY;
   p_stud_ref_no         award_aud.stud_ref_no%TYPE     := NULL;
   p_inst_code           award_aud.inst_code%TYPE       := NULL;
   p_session_code        award_aud.session_code%TYPE    := NULL;
   p_stud_crse_year_id   award.stud_crse_year_id%TYPE
                                                    := :OLD.stud_crse_year_id;
   p_stud_award_type     award.stud_award_type%TYPE;

BEGIN
   IF INSERTING
   THEN
      p_action := 'I';
      p_table_pkey1 := :NEW.award_id;
      p_stud_ref_no := :NEW.stud_ref_no;
      p_stud_crse_year_id := :NEW.stud_crse_year_id;
   ELSIF UPDATING
   THEN
      p_action := 'U';
   ELSIF DELETING
   THEN
      p_action := 'D';
      p_table_pkey1 := :OLD.award_id;
      p_username := :OLD.last_updated_by;
   END IF;
   
   

      p_column_name := 'NON_TUITION_FEE_ID';
      p_old := TO_CHAR (:OLD.non_tuition_fee_id);
      p_new := TO_CHAR (:NEW.non_tuition_fee_id);
      pk_steps_aud.ins_aw_aud (p_aud_date,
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
      p_old := TO_CHAR (:OLD.amount);
      p_new := TO_CHAR (:NEW.amount);
      pk_steps_aud.ins_aw_aud (p_aud_date,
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

      p_column_name := 'NET_AMOUNT';
      p_old := TO_CHAR (:OLD.net_amount);
      p_new := TO_CHAR (:NEW.net_amount);
      pk_steps_aud.ins_aw_aud (p_aud_date,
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

      p_column_name := 'CONTRIB_AMOUNT';
      p_old := TO_CHAR (:OLD.contrib_amount);
      p_new := TO_CHAR (:NEW.contrib_amount);
      pk_steps_aud.ins_aw_aud (p_aud_date,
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

      p_column_name := 'RECOVERED_AMOUNT';
      p_old := TO_CHAR (:OLD.recovered_amount);
      p_new := TO_CHAR (:NEW.recovered_amount);
      pk_steps_aud.ins_aw_aud (p_aud_date,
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
      p_column_name := 'TRAVEL_AWARD_TYPE';
      p_old := TO_CHAR (:OLD.travel_award_type);
      p_new := TO_CHAR (:NEW.travel_award_type);
      pk_steps_aud.ins_aw_aud (p_aud_date,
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


      p_column_name := 'UNCLAIMED_FEE_LOAN';
      p_old := TO_CHAR (:OLD.unclaimed_fee_loan);
      p_new := TO_CHAR (:NEW.unclaimed_fee_loan);
      pk_steps_aud.ins_aw_aud (p_aud_date,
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
      p_column_name := 'AWARD_TYPE_DESCRIPT';
      p_old := :OLD.award_type_descript;
      p_new := :NEW.award_type_descript;
      pk_steps_aud.ins_aw_aud (p_aud_date,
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
      pk_steps_aud.ins_aw_aud (p_aud_date,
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
END aw_iud;
/
