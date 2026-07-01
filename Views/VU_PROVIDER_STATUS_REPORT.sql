DROP VIEW ILA500.VU_PROVIDER_STATUS_REPORT;

/* Formatted on 22/06/2017 11:09:04 (QP5 v5.215.12089.38647) */
CREATE OR REPLACE FORCE VIEW ILA500.VU_PROVIDER_STATUS_REPORT
(
   LEARNER_APPLICATION_ID,
   SESSION_YEAR,
   ILAREFNUM,
   FORENAME,
   SURNAME,
   DOB,
   COURSELEVEL,
   COURSETYPE,
   CURRENT_COURSE_YEAR,
   FEESAWARDED,
   PAYMENTDATE,
   FEESTATUS,
   APPLSTATUS,
   UPDATEDSINCELASTRUN,
   RECALCULATED_FEE,
   DIFFERENCE,
   PAYMENT_DEDUCTION_DATE,
   CURRENT_PROVIDER,
   CURRENT_SESSION
)
AS
   ( /*
           The data source for the status reports data will be a database view V_PROVIDER_STATUS_REPORT.
           This view will encapsulate the logic that produces the data set for the report in a plain format,
           i.e. one row of the view will correspond to one row in the report without any manipulation.
           The database view should be producing data that as per the following select statement:*/
    SELECT la.learner_application_id,
           la.session_year,
           l.learner_id AS ilarefnum,
           l.forename,
           l.surname,
           l.dob,
           cl.course_level_desc AS courselevel,
           --ct.course_type_desc AS coursetype,
           la.course_title AS coursetype,
           la.current_course_year,
           pk_payments.get_app_payment (la.learner_application_id)
              AS feesawarded,
           ct.bacs_payment_date AS paymentdate,
           pk_payments.get_payment_status (la.learner_application_id)
              AS feestatus,
           CASE
              WHEN l.deceased_flag = 'Y'
              THEN
                 'DECEASED'
              WHEN (    la.recalculated_fee IS NOT NULL
                    AND st.status = 'CALCULATED')
              THEN
                 'RECALCULATED'
              ELSE
                 st.status
           END
              AS applstatus,
           pk_payments.get_updated_status (la.learner_application_id)
              AS updatedsincelastrun,
           la.recalculated_fee AS RECALCULATED_FEES,
           CASE
              WHEN la.recalculated_fee IS NOT NULL
              THEN
                   la.recalculated_fee
                 - pk_payments.get_app_payment (la.learner_application_id)
              ELSE
                 NULL
           END
              AS difference,
           CASE
              WHEN la.recalculated_fee IS NOT NULL
              THEN
                 PK_PAYMENTS.GET_RECALC_PAYMENT_DATE (
                    la.learner_application_id)
              ELSE
                 NULL
           END
              AS payment_date,
           la.provider_id AS current_provider,
           la.session_year AS current_session
      FROM ILA500.learner l,
           ILA500.learner_application la,
           ILA500.course_level cl,
           ILA500.course_type ct,
           ILA500.application_status st
     WHERE     la.learner_id = l.learner_id
           AND la.course_id = cl.course_id(+)
           AND la.course_type_id = ct.course_type_id(+)
           AND la.provider_id IS NOT NULL
           AND la.application_status_id = st.application_status_id
           AND (   la.session_year = (SELECT cval
                                        FROM ila500_config_data
                                       WHERE item_name = 'CURRENT_SESSION')
                OR (    la.session_year = pk_payments.get_current_session - 1
                    --              AND pk_payments.has_pending_payments (la.learner_application_id) = 'true'
                    AND EXISTS
                           (SELECT 1
                              FROM LEARNER_PAYMENT P
                             WHERE     P.Learner_application_id =
                                          LA.Learner_application_id
                                   AND P.payment_status_id = 1)
                    AND la.application_status_id = 2)
                OR (    la.session_year <
                           (SELECT cval
                              FROM ila500_config_data
                             WHERE item_name = 'CURRENT_SESSION')
                    AND EXISTS
                           (SELECT 1
                              FROM LEARNER_PAYMENT P
                             WHERE     P.Learner_application_id =
                                          LA.Learner_application_id
                                   AND P.payment_status_id = 1)
                    AND la.recalculated_fee IS NOT NULL
                    AND la.application_status_id = 2)));
commit;