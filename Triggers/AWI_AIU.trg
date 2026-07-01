DROP TRIGGER SGAS.AWI_AIU;

CREATE OR REPLACE TRIGGER SGAS.AWI_AIU
   AFTER INSERT OR DELETE OR UPDATE OF payment_due_date, net_amount
   ON SGAS.AWARD_INSTALMENT    FOR EACH ROW
DECLARE
   p_award_id   award.award_id%TYPE   := :OLD.award_id;
   v_chngd      VARCHAR2 (1)          := 'N';
BEGIN
   IF INSERTING
   THEN
      p_award_id := :NEW.award_id;
   END IF;

   IF NVL (:OLD.payment_due_date, '01/JAN/1900') <>
                                    NVL (:NEW.payment_due_date, '01/JAN/1900')
   THEN
      v_chngd := 'Y';
   END IF;

   IF NVL (:OLD.net_amount, '0') <> NVL (:NEW.net_amount, '0')
   THEN
      v_chngd := 'Y';
   END IF;

   IF v_chngd = 'Y'
   THEN
      pk_steps_changes.cslr_awi (p_award_id);
   END IF;
END awi_aiu;
/
