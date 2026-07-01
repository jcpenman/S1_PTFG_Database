DROP TRIGGER SGAS.TRIG_ADHOC_TYPE_SEQ;

CREATE OR REPLACE TRIGGER SGAS.TRIG_ADHOC_TYPE_SEQ
   BEFORE INSERT
   ON sgas.adhoc_type
   FOR EACH ROW
BEGIN
   SELECT adhoc_type_id_seq.NEXTVAL
     INTO :NEW.adhoc_type_id
     FROM DUAL;
END;                                                                        

--
-- INSERT DATA
--
/
