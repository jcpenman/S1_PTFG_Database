DROP TRIGGER SGAS.SCD_AIU;

CREATE OR REPLACE TRIGGER SGAS.SCD_AIU
   AFTER INSERT OR UPDATE OF cont_name,
                             cont_postcode,
                             cont_addr1,
                             cont_addr2,
                             cont_addr3,
                             cont_tel_no,
                             cont_rel_code
   ON sgas.stud_cont_details
   FOR EACH ROW
DECLARE
   p_stud_ref_no     stud_cont_details.stud_ref_no%TYPE   := :OLD.stud_ref_no;
   p_contact_ind     stud_cont_details.contact_ind%TYPE   := :OLD.contact_ind;
   p_cont_name       stud_cont_details.cont_name%TYPE;
   p_cont_postcode   stud_cont_details.cont_postcode%TYPE;
   p_cont_addr1      stud_cont_details.cont_addr1%TYPE;
   p_cont_addr2      stud_cont_details.cont_addr2%TYPE;
   p_cont_addr3      stud_cont_details.cont_addr3%TYPE;
   p_cont_tel_no     stud_cont_details.cont_tel_no%TYPE;
   p_cont_rel_code   stud_cont_details.cont_rel_code%TYPE;
   p_action          VARCHAR2 (1)                           := NULL;

BEGIN
   IF INSERTING
   THEN
      p_action := 'I';
      p_stud_ref_no := :NEW.stud_ref_no;
   ELSIF UPDATING
   THEN
      p_action := 'U';
      p_stud_ref_no := :OLD.stud_ref_no;
   END IF;

   IF p_action = 'I'                               
   THEN
      pk_steps_to_grass.update_scd_in_grass (:NEW.stud_ref_no,
                                             :NEW.contact_ind,
                                             :NEW.cont_name,
                                             :NEW.cont_postcode,
                                             :NEW.cont_addr1,
                                             :NEW.cont_addr2,
                                             :NEW.cont_addr3,
                                             :NEW.cont_tel_no,
                                             :NEW.cont_rel_code
                                            );
   ELSIF p_action = 'U'                             
   THEN
      pk_steps_to_grass.update_scd_in_grass (:OLD.stud_ref_no,
                                             :OLD.contact_ind,
                                             :NEW.cont_name,
                                             :NEW.cont_postcode,
                                             :NEW.cont_addr1,
                                             :NEW.cont_addr2,
                                             :NEW.cont_addr3,
                                             :NEW.cont_tel_no,
                                             :NEW.cont_rel_code
                                            );
   END IF;
END scd_aiu;
/
