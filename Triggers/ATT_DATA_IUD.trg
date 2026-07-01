DROP TRIGGER SGAS.ATT_DATA_IUD;

CREATE OR REPLACE TRIGGER SGAS.ATT_DATA_IUD
   AFTER INSERT OR DELETE OR UPDATE OF enrol_updated_by,
                                       attend_updated_by,
                                       restrict_support_enrol,
                                       restrict_payments_enrol,
                                       release_payments_enrol,
                                       restrict_support_attend,
                                       restrict_payments_attend,
                                       release_payments_attend,
                                       restrict_fee_support_attend,
                                       restrict_fee_attend,
                                       release_fee_attend,
                                       enrol_confirmed,
                                       enrol_required,
                                       ongoing_attendance_confirmed,
                                       ongoing_required,
                                       last_updated_by
   ON SGAS.ATTENDANCE_DATA    FOR EACH ROW
DECLARE
   p_aud_date      DATE                                   := SYSDATE;
   p_column_name   attendance_data_aud.column_name%TYPE   := NULL;
   p_table_pkey1   attendance_data_aud.table_pkey1%TYPE
                                                   := :OLD.attendance_data_id;
   p_old           authenticate_stud_aud.OLD%TYPE         := NULL;
   p_new           authenticate_stud_aud.NEW%TYPE         := NULL;
   p_action        authenticate_stud_aud.action%TYPE      := NULL;
   p_username      authenticate_stud_aud.username%TYPE
                                                      := :NEW.last_updated_by;
BEGIN
   IF INSERTING
   THEN
      p_action := 'I';
      p_table_pkey1 := :NEW.attendance_data_id;
   ELSIF UPDATING
   THEN
      p_action := 'U';
   ELSIF DELETING
   THEN
      p_action := 'D';
      p_table_pkey1 := :OLD.attendance_data_id;
      p_username := :OLD.last_updated_by;
   END IF;


   p_column_name := 'ENROL_UPDATED_BY';
   p_old := :OLD.enrol_updated_by;
   p_new := :NEW.enrol_updated_by;
   pk_steps_aud.ins_att_data_aud (p_aud_date,
                                  p_column_name,
                                  p_table_pkey1,
                                  p_old,
                                  p_new,
                                  p_action,
                                  p_username
                                 );
   p_column_name := 'ATTEND_UPDATED_BY';
   p_old := :OLD.attend_updated_by;
   p_new := :NEW.attend_updated_by;
   pk_steps_aud.ins_att_data_aud (p_aud_date,
                                  p_column_name,
                                  p_table_pkey1,
                                  p_old,
                                  p_new,
                                  p_action,
                                  p_username
                                 );
   p_column_name := 'RESTRICT_SUPPORT_ENROL';
   p_old := :OLD.restrict_support_enrol;
   p_new := :NEW.restrict_support_enrol;
   pk_steps_aud.ins_att_data_aud (p_aud_date,
                                  p_column_name,
                                  p_table_pkey1,
                                  p_old,
                                  p_new,
                                  p_action,
                                  p_username
                                 );
   p_column_name := 'RESTRICT_PAYMENTS_ENROL';
   p_old := :OLD.restrict_payments_enrol;
   p_new := :NEW.restrict_payments_enrol;
   pk_steps_aud.ins_att_data_aud (p_aud_date,
                                  p_column_name,
                                  p_table_pkey1,
                                  p_old,
                                  p_new,
                                  p_action,
                                  p_username
                                 );
   p_column_name := 'RELEASE_PAYMENTS_ENROL';
   p_old := :OLD.release_payments_enrol;
   p_new := :NEW.release_payments_enrol;
   pk_steps_aud.ins_att_data_aud (p_aud_date,
                                  p_column_name,
                                  p_table_pkey1,
                                  p_old,
                                  p_new,
                                  p_action,
                                  p_username
                                 );
   p_column_name := 'RESTRICT_SUPPORT_ATTEND';
   p_old := :OLD.restrict_support_attend;
   p_new := :NEW.restrict_support_attend;
   pk_steps_aud.ins_att_data_aud (p_aud_date,
                                  p_column_name,
                                  p_table_pkey1,
                                  p_old,
                                  p_new,
                                  p_action,
                                  p_username
                                 );
   p_column_name := 'RESTRICT_PAYMENTS_ATTEND';
   p_old := :OLD.restrict_payments_attend;
   p_new := :NEW.restrict_payments_attend;
   pk_steps_aud.ins_att_data_aud (p_aud_date,
                                  p_column_name,
                                  p_table_pkey1,
                                  p_old,
                                  p_new,
                                  p_action,
                                  p_username
                                 );
   p_column_name := 'RELEASE_PAYMENTS_ATTEND';
   p_old := :OLD.release_payments_attend;
   p_new := :NEW.release_payments_attend;
   pk_steps_aud.ins_att_data_aud (p_aud_date,
                                  p_column_name,
                                  p_table_pkey1,
                                  p_old,
                                  p_new,
                                  p_action,
                                  p_username
                                 );
   p_column_name := 'RESTRICT_FEE_SUPPORT_ATTEND';
   p_old := :OLD.restrict_fee_support_attend;
   p_new := :NEW.restrict_fee_support_attend;
   pk_steps_aud.ins_att_data_aud (p_aud_date,
                                  p_column_name,
                                  p_table_pkey1,
                                  p_old,
                                  p_new,
                                  p_action,
                                  p_username
                                 );
   p_column_name := 'RESTRICT_FEE_ATTEND';
   p_old := :OLD.restrict_fee_attend;
   p_new := :NEW.restrict_fee_attend;
   pk_steps_aud.ins_att_data_aud (p_aud_date,
                                  p_column_name,
                                  p_table_pkey1,
                                  p_old,
                                  p_new,
                                  p_action,
                                  p_username
                                 );
   p_column_name := 'RELEASE_FEE_ATTEND';
   p_old := :OLD.release_fee_attend;
   p_new := :NEW.release_fee_attend;
   pk_steps_aud.ins_att_data_aud (p_aud_date,
                                  p_column_name,
                                  p_table_pkey1,
                                  p_old,
                                  p_new,
                                  p_action,
                                  p_username
                                 );
   p_column_name := 'ENROL_CONFIRMED';
   p_old := :OLD.enrol_confirmed;
   p_new := :NEW.enrol_confirmed;
   pk_steps_aud.ins_att_data_aud (p_aud_date,
                                  p_column_name,
                                  p_table_pkey1,
                                  p_old,
                                  p_new,
                                  p_action,
                                  p_username
                                 );
   p_column_name := 'ENROL_REQUIRED';
   p_old := :OLD.enrol_required;
   p_new := :NEW.enrol_required;
   pk_steps_aud.ins_att_data_aud (p_aud_date,
                                  p_column_name,
                                  p_table_pkey1,
                                  p_old,
                                  p_new,
                                  p_action,
                                  p_username
                                 );
   p_column_name := 'ONGOING_ATTENDANCE_CONFIRMED';
   p_old := :OLD.ongoing_attendance_confirmed;
   p_new := :NEW.ongoing_attendance_confirmed;
   pk_steps_aud.ins_att_data_aud (p_aud_date,
                                  p_column_name,
                                  p_table_pkey1,
                                  p_old,
                                  p_new,
                                  p_action,
                                  p_username
                                 );
   p_column_name := 'ONGOING_REQUIRED';
   p_old := :OLD.ongoing_required;
   p_new := :NEW.ongoing_required;
   pk_steps_aud.ins_att_data_aud (p_aud_date,
                                  p_column_name,
                                  p_table_pkey1,
                                  p_old,
                                  p_new,
                                  p_action,
                                  p_username
                                 );                              
   p_column_name := 'LAST_UPDATED_BY';
   p_old := :OLD.last_updated_by;
   p_new := :NEW.last_updated_by;
   pk_steps_aud.ins_att_data_aud (p_aud_date,
                                  p_column_name,
                                  p_table_pkey1,
                                  p_old,
                                  p_new,
                                  p_action,
                                  p_username
                                 );
END att_data_iud;
/
