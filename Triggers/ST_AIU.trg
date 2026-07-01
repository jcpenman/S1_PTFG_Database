DROP TRIGGER SGAS.ST_AIU;

CREATE OR REPLACE TRIGGER SGAS.ST_AIU
   AFTER INSERT OR UPDATE OF abroad,
                             dob,
                             title,
                             initials,
                             forenames,
                             surname,
                             sex,
                             birth_country_code,
                             residence_country_code,
                             nation_country_code,
                             ucas_no,
                             suspend_payment,
                             birth_forenames,
                             birth_surname,
                             district_birth_cert_issued,
                             addr_corr_flag,
                             bankrupt_flag,
                             travel_method,
                             bank_validate,
                             mobile_tel_no,
                             email_addr,
                             payment_method,
                             ni_no,
                             account_no,
                             sort_code,
                             stud_suspend
   ON SGAS.STUD    FOR EACH ROW
DECLARE
   p_stud_ref_no                  stud.stud_ref_no%TYPE   := :OLD.stud_ref_no;
   p_abroad                       stud.abroad%TYPE;
   p_dob                          stud.dob%TYPE;
   p_title                        stud.title%TYPE;
   p_initials                     stud.initials%TYPE;
   p_forenames                    stud.forenames%TYPE;
   p_surname                      stud.surname%TYPE;
   p_sex                          stud.sex%TYPE;
   p_birth_country_code           stud.birth_country_code%TYPE;
   p_residence_country_code       stud.residence_country_code%TYPE;
   p_nation_country_code          stud.nation_country_code%TYPE;
   p_ucas_no                      stud.ucas_no%TYPE;
   p_suspend_payment              stud.suspend_payment%TYPE;
   p_birth_forenames              stud.birth_forenames%TYPE;
   p_birth_surname                stud.birth_surname%TYPE;
   p_district_birth_cert_issued   stud.district_birth_cert_issued%TYPE;
   p_addr_corr_flag               stud.addr_corr_flag%TYPE;
   p_bankrupt_flag                stud.bankrupt_flag%TYPE;
   p_travel_method                stud.travel_method%TYPE;
   p_bank_validate                stud.bank_validate%TYPE;
   p_mobile_tel_no                stud.mobile_tel_no%TYPE;
   p_email_addr                   stud.email_addr%TYPE;
   p_payment_method               stud.payment_method%TYPE;
   p_ni_no                        stud.ni_no%TYPE;
   p_account_no                   stud.account_no%TYPE;
   p_sort_code                    stud.sort_code%TYPE;
   p_action                       VARCHAR2 (1)                        := NULL;
   update_batch_recalc            VARCHAR2 (1)                         := 'N';
   will_update                    VARCHAR2 (1)                         := 'N';
   v_chngd                        VARCHAR2 (1)                         := 'N';
BEGIN
   IF INSERTING
   THEN
      p_action := 'I';
      p_stud_ref_no := :NEW.stud_ref_no;
   ELSIF UPDATING
   THEN
      p_action := 'U';
      p_stud_ref_no := :OLD.stud_ref_no;

      IF (NVL (:OLD.forenames, ' ') <> NVL (:NEW.forenames, ' '))
      THEN
         will_update := 'Y';
      ELSIF (NVL (:OLD.surname, ' ') <> NVL (:NEW.surname, ' '))
      THEN
         will_update := 'Y';
      ELSIF (NVL (:OLD.sex, ' ') <> NVL (:NEW.sex, ' '))
      THEN
         will_update := 'Y';
      ELSIF (:OLD.dob <> :NEW.dob)
      THEN
         will_update := 'Y';
      END IF;

      IF will_update = 'Y'
      THEN
         pk_steps_changes.stud_rep (:OLD.stud_ref_no,
                                    :NEW.forenames,
                                    :NEW.surname,
                                    :NEW.dob,
                                    :NEW.sex
                                   );
      END IF;
   END IF;

   IF (NVL (:OLD.forenames, ' ') <> NVL (:NEW.forenames, ' '))
   THEN
      v_chngd := 'Y';
   ELSIF (NVL (:OLD.surname, ' ') <> NVL (:NEW.surname, ' '))
   THEN
      v_chngd := 'Y';
   ELSIF (:OLD.dob <> :NEW.dob)
   THEN
      v_chngd := 'Y';
   ELSIF (NVL (:OLD.stud_suspend, 'BLANK') <> NVL (:NEW.stud_suspend, 'BLANK')
         )
   THEN
      v_chngd := 'Y';
   END IF;

   IF v_chngd = 'Y'
   THEN
      p_stud_ref_no := :OLD.stud_ref_no;
      pk_steps_changes.cslr_stud (p_stud_ref_no);
   END IF;

   IF (    (:OLD.payment_method IS NOT NULL
            AND :NEW.payment_method IS NOT NULL
           )
       AND (:OLD.payment_method <> :NEW.payment_method)
      )
   THEN
      update_batch_recalc := 'Y';
   ELSIF (NVL (:OLD.ni_no, ' ') <> NVL (:NEW.ni_no, ' '))
   THEN
      update_batch_recalc := 'Y';
   ELSIF (NVL (:OLD.account_no, ' ') <> NVL (:NEW.account_no, ' '))
   THEN
      update_batch_recalc := 'Y';
   ELSIF (NVL (:OLD.sort_code, ' ') <> NVL (:NEW.sort_code, ' '))
   THEN
      update_batch_recalc := 'Y';
   END IF;

   IF update_batch_recalc = 'Y'
   THEN
      pk_steps_to_grass.update_batch_recalc (p_stud_ref_no,
                                             :NEW.payment_method,
                                             :NEW.ni_no,
                                             :NEW.account_no,
                                             :NEW.sort_code
                                            );
   END IF;

   IF p_action = 'I'
   THEN
      pk_steps_to_grass.update_stud_in_grass
                                            (p_stud_ref_no,
                                             :NEW.abroad,
                                             :NEW.dob,
                                             :NEW.title,
                                             :NEW.initials,
                                             :NEW.forenames,
                                             :NEW.surname,
                                             :NEW.sex,
                                             :NEW.birth_country_code,
                                             :NEW.residence_country_code,
                                             :NEW.nation_country_code,
                                             :NEW.ucas_no,
                                             :NEW.suspend_payment,
                                             :NEW.birth_forenames,
                                             :NEW.birth_surname,
                                             :NEW.district_birth_cert_issued,
                                             :NEW.addr_corr_flag,
                                             :NEW.bankrupt_flag,
                                             :NEW.travel_method,
                                             :NEW.bank_validate,
                                             :NEW.mobile_tel_no,
                                             :NEW.email_addr,
                                             :NEW.payment_method,
                                             :NEW.ni_no,
                                             :NEW.account_no,
                                             :NEW.sort_code
                                            );
   ELSIF p_action = 'U'
   THEN
      pk_steps_to_grass.update_stud_in_grass
                                            (p_stud_ref_no,
                                             :NEW.abroad,
                                             :NEW.dob,
                                             :NEW.title,
                                             :NEW.initials,
                                             :NEW.forenames,
                                             :NEW.surname,
                                             :NEW.sex,
                                             :NEW.birth_country_code,
                                             :NEW.residence_country_code,
                                             :NEW.nation_country_code,
                                             :NEW.ucas_no,
                                             :NEW.suspend_payment,
                                             :NEW.birth_forenames,
                                             :NEW.birth_surname,
                                             :NEW.district_birth_cert_issued,
                                             :NEW.addr_corr_flag,
                                             :NEW.bankrupt_flag,
                                             :NEW.travel_method,
                                             :NEW.bank_validate,
                                             :NEW.mobile_tel_no,
                                             :NEW.email_addr,
                                             :NEW.payment_method,
                                             :NEW.ni_no,
                                             :NEW.account_no,
                                             :NEW.sort_code
                                            );
   END IF;

   /* Update the unpaid award_instalment to pay by new method*/
   IF     (NVL (:OLD.payment_method, ' ') <> NVL (:NEW.payment_method, ' '))
      AND :NEW.payment_method = 'B'
   THEN
      pk_steps_to_grass.update_aw_inst (p_stud_ref_no);

      /* Re-send student to the SLC for FILE 2 ONLY*/
      UPDATE stud_crse_year
         SET slc2_sent = 'N'
       WHERE stud_crse_year_id =
                (SELECT MAX (stud_crse_year_id)
                   FROM stud_crse_year
                  WHERE stud_ref_no = p_stud_ref_no
                    AND latest_crse_ind = 'Y'
                    AND first_slc1_sent_date IS NOT NULL);
   END IF;
END st_aiu;
/
