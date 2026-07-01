DROP TRIGGER SGAS.TRIG_DSA_CAT_SEQ;

CREATE OR REPLACE TRIGGER SGAS.TRIG_DSA_CAT_SEQ
   BEFORE INSERT
   ON sgas.dsa_category
   FOR EACH ROW
BEGIN
   SELECT dsa_cat_id_seq.NEXTVAL
     INTO :NEW.dsa_category_id
     FROM DUAL;
END;                                                                        

--
-- INSERT DATA
--
/
