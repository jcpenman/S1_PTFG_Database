DROP TRIGGER SGAS.TRIG_AWARD_TYPE_SEQ;

CREATE OR REPLACE TRIGGER SGAS.TRIG_AWARD_TYPE_SEQ
   BEFORE INSERT
   ON SGAS.stud_award_type
   FOR EACH ROW
BEGIN
   SELECT stud_award_type_id_seq.NEXTVAL
     INTO :NEW.stud_award_type_id
     FROM DUAL;
END;                                                            

--
-- INSERT DATA
--
/
