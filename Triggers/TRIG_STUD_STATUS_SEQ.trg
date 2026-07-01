DROP TRIGGER SGAS.TRIG_STUD_STATUS_SEQ;

CREATE OR REPLACE TRIGGER SGAS.TRIG_STUD_STATUS_SEQ
   BEFORE INSERT
   ON sgas.student_status
   FOR EACH ROW
BEGIN
   SELECT student_status_id_seq.NEXTVAL
     INTO :NEW.student_status_id
     FROM DUAL;
END;                                                                        

--
-- INSERT DATA
--
/
