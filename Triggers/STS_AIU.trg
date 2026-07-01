DROP TRIGGER SGAS.STS_AIU;

CREATE OR REPLACE TRIGGER SGAS.STS_AIU
   AFTER UPDATE OF session_suspend
   ON SGAS.STUD_SESSION    REFERENCING OLD AS OLD NEW AS NEW
   FOR EACH ROW
DECLARE
   p_action            stud_session_aud.action%TYPE        := NULL;
   p_stud_session_id   stud_session.stud_session_id%TYPE
                                                      := :OLD.stud_session_id;
   v_chngd             VARCHAR2 (1)                        := 'N';
BEGIN
   IF UPDATING
   THEN
      p_action := 'U';
   END IF;

   IF p_action = 'U'
   THEN
      IF :OLD.session_suspend <> :NEW.session_suspend
      THEN
         v_chngd := 'Y';
      END IF;
   END IF;

   IF v_chngd = 'Y'
   THEN
      pk_steps_changes.cslr_stud_sess (p_stud_session_id);
   END IF;
END sts_aiu;
/
