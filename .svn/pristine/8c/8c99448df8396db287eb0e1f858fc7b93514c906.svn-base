DROP TRIGGER SGAS.TRIG_EMP_LOCK_IUD;

CREATE OR REPLACE TRIGGER SGAS.TRIG_EMP_LOCK_IUD
   AFTER INSERT
   ON sgas.employee_locks
   FOR EACH ROW
DECLARE
   p_ref_type_id    employee_locks.reference_type_id%TYPE
                                                    := :NEW.reference_type_id;
   p_username       employee_locks.username%TYPE            := :NEW.username;
   p_reference_id   employee_locks.reference_id%TYPE     := :NEW.reference_id;
   v_case_number    employee_cases.case_number%TYPE;
   v_ref_id         employee_cases.reference_id%TYPE;
BEGIN

   IF p_ref_type_id = 'STUDENT'
   THEN
      
      SELECT count (ec.reference_id)
        INTO v_ref_id
        FROM employee_cases ec
       WHERE ec.reference_id = p_reference_id;

      IF v_ref_id = 0
      THEN
         SELECT MAX (ec.case_number)
           INTO v_case_number
           FROM employee_cases ec
          WHERE ec.username = p_username;

         IF v_case_number IS NULL
         THEN
            INSERT INTO employee_cases
                        (username, reference_id, case_number, date_entered
                        )
                 VALUES (p_username, p_reference_id, 1, SYSDATE
                        );
         ELSIF v_case_number < 10
         THEN
            UPDATE employee_cases ec
               SET ec.case_number = ec.case_number + 1
             WHERE ec.username = p_username;

            INSERT INTO employee_cases
                        (username, reference_id, case_number, date_entered
                        )
                 VALUES (p_username, p_reference_id, 1, SYSDATE
                        );
         ELSIF v_case_number = 10
         THEN
            DELETE      employee_cases ec
                  WHERE ec.case_number = 10 AND ec.username = p_username;

            UPDATE employee_cases ec
               SET ec.case_number = ec.case_number + 1
             WHERE ec.username = p_username;

            INSERT INTO employee_cases
                        (username, reference_id, case_number, date_entered
                        )
                 VALUES (p_username, p_reference_id, 1, SYSDATE
                        );
         END IF;
      END IF;
   END IF;
EXCEPTION
   WHEN NO_DATA_FOUND
   THEN
      v_ref_id := 0;
      v_case_number := 0;
END trig_emp_lock_iud;
/
