DROP TRIGGER SGAS.STH_AIU;

CREATE OR REPLACE TRIGGER SGAS.STH_AIU
   AFTER INSERT OR UPDATE OF out_uk,
                             house_no_name,
                             addr_l1,
                             addr_l2,
                             addr_l3,
                             addr_l4,
                             post_code,
                             addr_easting,
                             addr_northing,
                             tele_no,
                             mailsort
   ON sgas.stud_home_addr
   FOR EACH ROW
DECLARE
   p_stud_ref_no       stud_home_addr.stud_ref_no%TYPE    := :OLD.stud_ref_no;
   p_start_date        stud_home_addr.start_date%TYPE          := SYSDATE;
   p_out_uk            stud_home_addr.out_uk%TYPE;
   p_house_no_name     stud_home_addr.house_no_name%TYPE;
   p_addr_l1           stud_home_addr.addr_l1%TYPE;
   p_addr_l2           stud_home_addr.addr_l2%TYPE;
   p_addr_l3           stud_home_addr.addr_l3%TYPE;
   p_addr_l4           stud_home_addr.addr_l4%TYPE;
   p_post_code         stud_home_addr.post_code%TYPE;
   p_addr_easting      stud_home_addr.addr_easting%TYPE;
   p_addr_northing     stud_home_addr.addr_northing%TYPE;
   p_tele_no           stud_home_addr.tele_no%TYPE;
   p_end_date          stud_home_addr.end_date%TYPE            := NULL;
   p_mailsort          stud_home_addr.mailsort%TYPE;
   p_action            VARCHAR2 (1)                            := NULL;
   v_ben1              VARCHAR2 (1)                            := NULL;
   v_ben2              VARCHAR2 (1)                            := NULL;
   v_current_session   config_data.cval%TYPE;
   v_max_stcy_id       stud_crse_year.stud_crse_year_id%TYPE;
BEGIN
   -- dbms_output.put_line('*******TRIGGER1 HAS FIRED*******');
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
      pk_steps_to_grass.update_sha_in_grass (:NEW.stud_ref_no,
                                             :NEW.start_date,
                                             :NEW.out_uk,
                                             :NEW.house_no_name,
                                             :NEW.addr_l1,
                                             :NEW.addr_l2,
                                             :NEW.addr_l3,
                                             :NEW.addr_l4,
                                             :NEW.post_code,
                                             :NEW.addr_easting,
                                             :NEW.addr_northing,
                                             :NEW.tele_no,
                                             :NEW.end_date,
                                             :NEW.mailsort
                                            );
   ELSIF p_action = 'U'
   THEN
      pk_steps_to_grass.update_sha_in_grass (:OLD.stud_ref_no,
                                             :NEW.start_date,
                                             :NEW.out_uk,
                                             :NEW.house_no_name,
                                             :NEW.addr_l1,
                                             :NEW.addr_l2,
                                             :NEW.addr_l3,
                                             :NEW.addr_l4,
                                             :NEW.post_code,
                                             :NEW.addr_easting,
                                             :NEW.addr_northing,
                                             :NEW.tele_no,
                                             :NEW.end_date,
                                             :NEW.mailsort
                                            );
   END IF;

   SELECT cval
     INTO v_current_session
     FROM config_data
    WHERE item_name = 'CURRENT_SESSION';

   SELECT MAX (stud_crse_year_id)
     INTO v_max_stcy_id
     FROM stud_crse_year
    WHERE stud_ref_no = :NEW.stud_ref_no AND latest_crse_ind = 'Y';

    --    dbms_output.put_line('*******TRIGGER2 HAS FIRED*******');
   /* Re-send student to the SLC for latest stud_crse_year record only*/
   UPDATE stud_crse_year
      SET slc1_sent = 'N',
          slc2_sent = 'N'
    WHERE stud_crse_year_id = v_max_stcy_id
      AND first_slc1_sent_date IS NOT NULL;

   /* issue a new award letter when address has changed for latest stud_crse_year record in current session only */
   UPDATE stud_crse_year
      SET sal_sent = 'N',
          req_dup = 'Y'
    WHERE stud_crse_year_id =
             (SELECT MAX (stud_crse_year_id)
                FROM stud_crse_year
               WHERE stud_ref_no = :NEW.stud_ref_no
                 AND latest_crse_ind = 'Y'
                 AND sal_sent_date IS NOT NULL
                 AND session_code = v_current_session);

--   dbms_output.put_line('*******TRIGGER3 HAS FIRED*******');
   SELECT apply_to_ben_1, apply_to_ben_2
     INTO v_ben1, v_ben2
     FROM home_addr_change@web x
    WHERE stud_ref_no = :NEW.stud_ref_no
      AND TRUNC (change_date) = TRUNC (SYSDATE)
      AND change_date = (SELECT MAX (change_date)
                           FROM home_addr_change@web
                          WHERE stud_ref_no = :NEW.stud_ref_no);

   IF v_ben1 = 'Y'
   THEN
      UPDATE benefactor
         SET house_no_name = :NEW.house_no_name,
             addr_l1 = :NEW.addr_l1,
             addr_l2 = :NEW.addr_l2,
             addr_l3 = :NEW.addr_l3,
             addr_l4 = :NEW.addr_l4,
             post_code = :NEW.post_code,
             mailsort = :NEW.mailsort
       WHERE ben_id = (SELECT MAX (ben1_id)
                         FROM stud_session
                        WHERE stud_ref_no = :NEW.stud_ref_no);
   END IF;

   IF v_ben2 = 'Y'
   THEN
      UPDATE benefactor
         SET house_no_name = :NEW.house_no_name,
             addr_l1 = :NEW.addr_l1,
             addr_l2 = :NEW.addr_l2,
             addr_l3 = :NEW.addr_l3,
             addr_l4 = :NEW.addr_l4,
             post_code = :NEW.post_code,
             mailsort = :NEW.mailsort
       WHERE ben_id = (SELECT MAX (ben2_id)
                         FROM stud_session
                        WHERE stud_ref_no = :NEW.stud_ref_no);
   END IF;
--   dbms_output.put_line('*******TRIGGER4 HAS FIRED*******');
EXCEPTION
   WHEN OTHERS
   THEN
      v_ben1 := 'N';
      v_ben2 := 'N';
END sth_aiu;
/
