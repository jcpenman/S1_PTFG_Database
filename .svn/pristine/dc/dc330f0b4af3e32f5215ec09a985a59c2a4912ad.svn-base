DROP TRIGGER SGAS.TRIG_JA_CASE_TYPE_SEQ;

CREATE OR REPLACE TRIGGER SGAS.TRIG_JA_CASE_TYPE_SEQ
   BEFORE INSERT
   ON sgas.ja_case_type
   FOR EACH ROW
BEGIN
   SELECT ja_case_type_id_seq.NEXTVAL
     INTO :NEW.ja_case_type_id
     FROM DUAL;
END;                                                                       

--
-- INSERT DATA
--
/
