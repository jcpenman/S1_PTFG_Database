DROP VIEW ILA500.VU_PROVIDER_PAYMENT_REPORT;

/* Formatted on 22/06/2017 11:18:54 (QP5 v5.215.12089.38647) */
CREATE OR REPLACE FORCE VIEW ILA500.VU_PROVIDER_PAYMENT_REPORT
(
   PROVIDER_ID,
   SESSION_YEAR,
   ILAREFNUM,
   FORENAME,
   SURNAME,
   DOB,
   COURSELEVEL,
   COURSETYPE,
   CURRENT_COURSE_YEAR,
   FEESCALCULATED,
   FEESALREADYPAID,
   FEESAWARDED,
   PAYMENTDATE,
   APPLSTATUS,
   CURRENT_SESSION,
   BACS_RUN_ID,
   PROV_PAYMENT_DATE
)
AS
   ( /*
           The data source for the payment reports data will be a database view V_PROVIDER_PAYMENT_REPORT. This view will encapsulate the logic that produces the data set for the report in a plain format, i.e. one row of the view will correspond to one row in the report without any manipulation.
           The database view should be producing data that as per the following select statement:
           */
    SELECT DISTINCT
           la.provider_id,
           la.session_year,
           l.learner_id AS ilarefnum,
           l.forename,
           l.surname,
           l.dob,
           cl.course_level_desc AS courselevel,
           --ct.course_type_desc AS coursetype,
           la.course_title AS coursetype,
           la.current_course_year,
           la.fee_calculated AS feescalculated,
           --la.fee_calculated as feesalreadypaid,
           pk_payments.getPayReportFeesAlreadyPaid (
              la.learner_application_id)
              AS feesalreadypaid,
           --pk_payments.get_app_paymentPaymentReports (
           pk_payments.getPaymentReportFeesAwarded (
              la.learner_application_id)
              AS feesawarded,
           ct.bacs_payment_date AS paymentdate,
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
           la.session_year AS current_session,
           pp.bacs_run_id AS bacs_run_id,
           pp.last_updated_on AS prov_payment_date
      FROM learner l,
           learner_application la,
           course_level cl,
           course_type ct,
           application_status st,
           learner_payment lp,
           provider_payment pp,
           payment_status ps
     WHERE     la.learner_id = l.learner_id
           AND la.course_id = cl.course_id
           AND la.course_type_id = ct.course_type_id
           AND la.application_status_id = st.application_status_id
           AND lp.learner_application_id = la.learner_application_id
           AND pp.provider_payment_id = lp.provider_payment_id
           AND pp.payment_status_id = ps.payment_status_id
           AND ps.payment_desc = 'PAID');


DROP PUBLIC SYNONYM VU_PROVIDER_PAYMENT_REPORT;

CREATE OR REPLACE PUBLIC SYNONYM VU_PROVIDER_PAYMENT_REPORT FOR ILA500.VU_PROVIDER_PAYMENT_REPORT;

commit;
