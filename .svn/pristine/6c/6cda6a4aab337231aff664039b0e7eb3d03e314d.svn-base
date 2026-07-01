DROP TRIGGER SGAS.STUD_INC_IUD;

CREATE OR REPLACE TRIGGER SGAS.stud_inc_iud
   AFTER INSERT OR DELETE OR UPDATE OF stud_income_id,
                                       stud_session_id,
                                       income_type,
                                       amount
   ON SGAS.STUD_INCOME
   FOR EACH ROW
DECLARE
   p_aud_date       DATE                                := SYSDATE;
   p_column_name    stud_income_aud.column_name%TYPE    := NULL;
   p_table_pkey1    stud_income_aud.table_pkey1%TYPE   := :OLD.stud_income_id;
   p_table_pkey2    stud_income_aud.table_pkey2%TYPE   := :OLD.stud_session_id;
   p_old            stud_income_aud.OLD%TYPE            := NULL;
   p_new            stud_income_aud.NEW%TYPE            := NULL;
   p_action         stud_income_aud.action%TYPE         := NULL;
   p_username       stud_income_aud.username%TYPE     := :NEW.last_updated_by;
BEGIN
   IF INSERTING
   THEN
      p_action := 'I';
      p_table_pkey1 := :NEW.stud_income_id;
      p_table_pkey2 := :NEW.stud_session_id;
   ELSIF UPDATING
   THEN
      p_action := 'U';
   ELSIF DELETING
   THEN
      p_action := 'D';
      p_table_pkey1 := :OLD.stud_income_id;
      p_table_pkey2 := :OLD.stud_session_id;
      p_username := :OLD.last_updated_by;
   END IF;

   p_column_name := 'STUD_INCOME_ID';
   p_old := :OLD.stud_income_id;
   p_new := :NEW.stud_income_id;
   pk_steps_aud.ins_stud_inc_aud (p_aud_date,
                                  p_column_name,
                                  p_table_pkey1,
                                  p_table_pkey2,
                                  p_old,
                                  p_new,
                                  p_action,
                                  p_username
                                 );
   p_column_name := 'STUD_SESSION_ID';
   p_old := :OLD.stud_session_id;
   p_new := :NEW.stud_session_id;
   pk_steps_aud.ins_stud_inc_aud (p_aud_date,
                                  p_column_name,
                                  p_table_pkey1,
                                  p_table_pkey2,
                                  p_old,
                                  p_new,
                                  p_action,
                                  p_username
                                 );
   p_column_name := 'INCOME_TYPE';
   p_old := :OLD.income_type;
   p_new := :NEW.income_type;
   pk_steps_aud.ins_stud_inc_aud (p_aud_date,
                                  p_column_name,
                                  p_table_pkey1,
                                  p_table_pkey2,
                                  p_old,
                                  p_new,
                                  p_action,
                                  p_username
                                 );
   p_column_name := 'AMOUNT';
   p_old := :OLD.amount;
   p_new := :NEW.amount;
   pk_steps_aud.ins_stud_inc_aud (p_aud_date,
                                  p_column_name,
                                  p_table_pkey1,
                                  p_table_pkey2,
                                  p_old,
                                  p_new,
                                  p_action,
                                  p_username
                                 );
   p_column_name := 'LAST_UPDATED_BY';
   p_old := :OLD.last_updated_by;
   p_new := :NEW.last_updated_by;
   pk_steps_aud.ins_stud_inc_aud (p_aud_date,
                                  p_column_name,
                                  p_table_pkey1,
                                  p_table_pkey2,
                                  p_old,
                                  p_new,
                                  p_action,
                                  p_username
                                 );
END stud_inc_iud;
/
