DROP TRIGGER SGAS.SC_BAT_IUD;

CREATE OR REPLACE TRIGGER SGAS.SC_BAT_IUD
after    insert or delete or update of DPB_BATCH_REF, 
                                      DPB_COUNT,
                                      DPB_AC_YEAR, 
                                      DPB_AC_PERIOD, 
                                      DPB_TOTAL_PAYMENT, 
                                      DPB_TOTAL_VOLUME, 
                                      DPB_TOTAL_VAT, 
                                      DPB_BATCH_CREATION_DATE, 
                                      DPB_ALLOW_SUSPENSE,  
                                      DPB_VALIDATE_ONLY, 
                                      DPB_STATUS, 
                                      ARC_ID, 
                                      ARC_RESTORE_DATE,
                                      LAST_UPDATED_BY
 
ON SGAS.SCOAP_BATCHES for    each row
declare
    p_aud_date       DATE                                      := SYSDATE;
        p_column_name    scoap_batches_aud.column_name%TYPE        := NULL;
        p_table_pkey1    scoap_batches_aud.table_pkey1%TYPE        := :OLD.DPB_BATCH_REF;
        p_table_pkey2    scoap_batches_aud.table_pkey2%TYPE    := NULL;
        p_table_pkey3    scoap_batches_aud.table_pkey3%TYPE    := NULL;
        p_table_pkey4    scoap_batches_aud.table_pkey4%TYPE    := NULL;
        p_table_pkey5    scoap_batches_aud.table_pkey5%TYPE    := NULL;
        p_old            scoap_batches_aud.OLD%TYPE            := NULL;
        p_new            scoap_batches_aud.NEW%TYPE            := NULL;
        p_action         scoap_batches_aud.action%TYPE         := NULL;
        p_username       scoap_batches_aud.username%TYPE       := :NEW.LAST_UPDATED_BY;
        p_stud_ref_no    scoap_batches_aud.stud_ref_no%TYPE    := NULL;
        p_inst_code      scoap_batches_aud.inst_code%TYPE      := NULL;
        p_session_code   scoap_batches_aud.session_code%TYPE   := NULL;

begin
   IF INSERTING
   THEN
      p_action := 'I';
      p_table_pkey1 := :NEW.DPB_BATCH_REF;
   ELSIF UPDATING
   THEN
      p_action := 'U';
   ELSIF DELETING
   THEN
      p_action := 'D';
      p_table_pkey1 := :OLD.DPB_BATCH_REF;
      p_username := :OLD.LAST_UPDATED_BY;
   END IF;

    P_COLUMN_NAME     := 'DPB_BATCH_REF';
    P_OLD        := :old.DPB_BATCH_REF;
    P_NEW        := :new.DPB_BATCH_REF;
    pk_steps_aud.ins_sc_bat_aud (p_aud_date,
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
    P_COLUMN_NAME     := 'DPB_COUNT';
    P_OLD        := to_char(:old.DPB_COUNT);
    P_NEW        := to_char(:new.DPB_COUNT);
    pk_steps_aud.ins_sc_bat_aud (p_aud_date,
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
    P_COLUMN_NAME     := 'DPB_AC_YEAR';
    P_OLD        := to_char(:old.DPB_AC_YEAR);
    P_NEW        := to_char(:new.DPB_AC_YEAR);
    pk_steps_aud.ins_sc_bat_aud (p_aud_date,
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
    P_COLUMN_NAME     := 'DPB_AC_PERIOD';
    P_OLD        := to_char(:old.DPB_AC_PERIOD);
    P_NEW        := to_char(:new.DPB_AC_PERIOD);
    pk_steps_aud.ins_sc_bat_aud (p_aud_date,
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
    P_COLUMN_NAME     := 'DPB_TOTAL_PAYMENT';
    P_OLD        := to_char(:old.DPB_TOTAL_PAYMENT);
    P_NEW        := to_char(:new.DPB_TOTAL_PAYMENT);
    pk_steps_aud.ins_sc_bat_aud (p_aud_date,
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
    P_COLUMN_NAME     := 'DPB_TOTAL_VOLUME';
    P_OLD        := to_char(:old.DPB_TOTAL_VOLUME);
    P_NEW        := to_char(:new.DPB_TOTAL_VOLUME);
    pk_steps_aud.ins_sc_bat_aud (p_aud_date,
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
    P_COLUMN_NAME     := 'DPB_TOTAL_VAT';
    P_OLD        := to_char(:old.DPB_TOTAL_VAT);
    P_NEW        := to_char(:new.DPB_TOTAL_VAT);
    pk_steps_aud.ins_sc_bat_aud (p_aud_date,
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
    P_COLUMN_NAME     := 'DPB_BATCH_CREATION_DATE';
    P_OLD        := to_char(:old.DPB_BATCH_CREATION_DATE,'DD/MM/YYYY HH24:MI');
    P_NEW        := to_char(:new.DPB_BATCH_CREATION_DATE,'DD/MM/YYYY HH24:MI');
    pk_steps_aud.ins_sc_bat_aud (p_aud_date,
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
    P_COLUMN_NAME     := 'DPB_ALLOW_SUSPENSE';
    P_OLD        := :old.DPB_ALLOW_SUSPENSE;
    P_NEW        := :new.DPB_ALLOW_SUSPENSE;
    pk_steps_aud.ins_sc_bat_aud (p_aud_date,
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
    P_COLUMN_NAME     := 'DPB_VALIDATE_ONLY';
    P_OLD        := :old.DPB_VALIDATE_ONLY;
    P_NEW        := :new.DPB_VALIDATE_ONLY;
    pk_steps_aud.ins_sc_bat_aud (p_aud_date,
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
    P_COLUMN_NAME     := 'DPB_STATUS';
    P_OLD        := :old.DPB_STATUS;
    P_NEW        := :new.DPB_STATUS;
    pk_steps_aud.ins_sc_bat_aud (p_aud_date,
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
    P_COLUMN_NAME     := 'ARC_ID';
    P_OLD        := to_char(:old.ARC_ID);
    P_NEW        := to_char(:new.ARC_ID);
    pk_steps_aud.ins_sc_bat_aud (p_aud_date,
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
    P_COLUMN_NAME     := 'ARC_RESTORE_DATE';
    P_OLD        := to_char(:old.ARC_RESTORE_DATE,'DD/MM/YYYY HH24:MI');
    P_NEW        := to_char(:new.ARC_RESTORE_DATE,'DD/MM/YYYY HH24:MI');
    pk_steps_aud.ins_sc_bat_aud (p_aud_date,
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
    P_COLUMN_NAME     := 'LAST_UPDATED_BY';
    P_OLD        := :old.LAST_UPDATED_BY;
    P_NEW        := :new.LAST_UPDATED_BY;
    pk_steps_aud.ins_sc_bat_aud (p_aud_date,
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
end SC_BAT_IUD;
/
