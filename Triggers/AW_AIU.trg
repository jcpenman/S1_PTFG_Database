DROP TRIGGER SGAS.AW_AIU;

CREATE OR REPLACE TRIGGER SGAS.AW_AIU
   AFTER INSERT OR DELETE OR UPDATE OF amount, net_amount, contrib_amount
   ON SGAS.AWARD    FOR EACH ROW
DECLARE
   p_column_name         award_aud.column_name%TYPE     := NULL;
   p_old                 award_aud.OLD%TYPE             := NULL;
   p_new                 award_aud.NEW%TYPE             := NULL;
   p_action              award_aud.action%TYPE          := NULL;
   p_session_code        award.session_code%TYPE    := NULL;
   p_stud_crse_year_id   award.stud_crse_year_id%TYPE
                                                    := :OLD.stud_crse_year_id;
   p_src                 award.award_src%TYPE           := :OLD.award_src;
   p_stud_award_type     award.stud_award_type%TYPE;
   v_temp                VARCHAR2 (1)                   := NULL;
BEGIN
   IF INSERTING
   THEN
      p_action := 'I';
      p_stud_crse_year_id := :NEW.stud_crse_year_id;
      p_src := :NEW.award_src;
   ELSIF UPDATING
   THEN
      p_action := 'U';
   ELSIF DELETING
   THEN
      p_action := 'D';
      p_src := :OLD.award_src;
   END IF;

   SELECT session_code
     INTO p_session_code
     FROM stud_crse_year
    WHERE stud_crse_year_id = p_stud_crse_year_id;

   p_column_name := 'AMOUNT';
   p_old := TO_CHAR (:OLD.amount);
   p_new := TO_CHAR (:NEW.amount);

   IF p_src = 'T'
   THEN
      pk_steps_changes.award_net_change (p_old, p_new, p_stud_crse_year_id);
   END IF;

   p_column_name := 'NET_AMOUNT';
   p_old := TO_CHAR (:OLD.net_amount);
   p_new := TO_CHAR (:NEW.net_amount);

   IF p_src = 'T'
   THEN
      pk_steps_changes.award_net_change (p_old, p_new, p_stud_crse_year_id);
      pk_steps_changes.cslr_award (p_old, p_new, p_stud_crse_year_id);
   END IF;

   p_column_name := 'CONTRIB_AMOUNT';
   p_old := TO_CHAR (:OLD.contrib_amount);
   p_new := TO_CHAR (:NEW.contrib_amount);

   IF p_src = 'T'
   THEN
      pk_steps_changes.award_contrib_change (p_old,
                                             p_new,
                                             p_stud_crse_year_id
                                            );
   END IF;
EXCEPTION
   WHEN OTHERS
   THEN
      v_temp := 'N';
END aw_aiu;
/
