-- Remove any sequence numbers larger than 32 and reset the sequence
DELETE FROM ILA500.COURSE_TYPE WHERE COURSE_TYPE_ID > 32;

DROP SEQUENCE ILA500.COURSE_TYPE_ID_SEQ;

CREATE SEQUENCE ILA500.COURSE_TYPE_ID_SEQ
  START WITH 33
  MAXVALUE 999999999999
  MINVALUE 1
  NOCYCLE
  NOCACHE
  NOORDER;
  
  
--ADHOC SCRIPT TO UPDATE COURSE TYPE TABLE WITH NEW DATES

INSERT INTO ILA500.COURSE_TYPE (
                                BACS_PAYMENT_DATE,
                                COURSE_TYPE_DESC,
                                FEE_CUT_OFF_DATE,
                                FEE_PERIOD_START,
                                FEE_PERIOD_END,
                                SUBMITTED_DATE,
                                BATCH_RUN_DATE,
                                SESSION_YEAR,
                                LAST_UPDATED_BY,
                                LAST_UPDATED_ON)
     VALUES (
             TO_DATE ('20/01/2017 00:00:00', 'DD/MM/YYYY HH24:MI:SS'),
             'JANUARY PAYMENT',
             TO_DATE ('01/12/2016 00:00:00', 'DD/MM/YYYY HH24:MI:SS'),
             TO_DATE ('01/08/2016 00:00:00', 'DD/MM/YYYY HH24:MI:SS'),
             TO_DATE ('31/12/2016 00:00:00', 'DD/MM/YYYY HH24:MI:SS'),
             TO_DATE ('06/01/2017 00:00:00', 'DD/MM/YYYY HH24:MI:SS'),
             TO_DATE ('13/01/2017 00:00:00', 'DD/MM/YYYY HH24:MI:SS'),
             2016,
             'ILA500',
             SYSDATE);

INSERT INTO ILA500.COURSE_TYPE (
                                BACS_PAYMENT_DATE,
                                COURSE_TYPE_DESC,
                                FEE_CUT_OFF_DATE,
                                FEE_PERIOD_START,
                                FEE_PERIOD_END,
                                SUBMITTED_DATE,
                                BATCH_RUN_DATE,
                                SESSION_YEAR,
                                LAST_UPDATED_BY,
                                LAST_UPDATED_ON)
     VALUES (
             TO_DATE ('21/03/2017 00:00:00', 'DD/MM/YYYY HH24:MI:SS'),
             'APRIL PAYMENT',
             TO_DATE ('01/03/2017 00:00:00', 'DD/MM/YYYY HH24:MI:SS'),
             TO_DATE ('01/01/2017 00:00:00', 'DD/MM/YYYY HH24:MI:SS'),
             TO_DATE ('31/03/2017 00:00:00', 'DD/MM/YYYY HH24:MI:SS'),
             TO_DATE ('23/03/2017 00:00:00', 'DD/MM/YYYY HH24:MI:SS'),
             TO_DATE ('14/03/2017 00:00:00', 'DD/MM/YYYY HH24:MI:SS'),
             2016,
             'ILA500',
             SYSDATE);

INSERT INTO ILA500.COURSE_TYPE (
                                BACS_PAYMENT_DATE,
                                COURSE_TYPE_DESC,
                                FEE_CUT_OFF_DATE,
                                FEE_PERIOD_START,
                                FEE_PERIOD_END,
                                SUBMITTED_DATE,
                                BATCH_RUN_DATE,
                                SESSION_YEAR,
                                LAST_UPDATED_BY,
                                LAST_UPDATED_ON)
     VALUES (
             TO_DATE ('21/06/2017 00:00:00', 'DD/MM/YYYY HH24:MI:SS'),
             'JULY PAYMENT',
             TO_DATE ('01/06/2017 00:00:00', 'DD/MM/YYYY HH24:MI:SS'),
             TO_DATE ('01/04/2017 00:00:00', 'DD/MM/YYYY HH24:MI:SS'),
             TO_DATE ('30/06/2017 00:00:00', 'DD/MM/YYYY HH24:MI:SS'),
             TO_DATE ('22/06/2017 00:00:00', 'DD/MM/YYYY HH24:MI:SS'),
             TO_DATE ('14/06/2017 00:00:00', 'DD/MM/YYYY HH24:MI:SS'),
             2016,
             'ILA500',
             SYSDATE);

INSERT INTO ILA500.COURSE_TYPE (
                                BACS_PAYMENT_DATE,
                                COURSE_TYPE_DESC,
                                FEE_CUT_OFF_DATE,
                                FEE_PERIOD_START,
                                FEE_PERIOD_END,
                                SUBMITTED_DATE,
                                BATCH_RUN_DATE,
                                SESSION_YEAR,
                                LAST_UPDATED_BY,
                                LAST_UPDATED_ON)
     VALUES (
             TO_DATE ('21/09/2017 00:00:00', 'DD/MM/YYYY HH24:MI:SS'),
             'OCTOBER PAYMENT',
             TO_DATE ('01/07/2017 00:00:00', 'DD/MM/YYYY HH24:MI:SS'),
             TO_DATE ('01/07/2017 00:00:00', 'DD/MM/YYYY HH24:MI:SS'),
             TO_DATE ('31/07/2017 00:00:00', 'DD/MM/YYYY HH24:MI:SS'),
             TO_DATE ('23/09/2017 00:00:00', 'DD/MM/YYYY HH24:MI:SS'),
             TO_DATE ('14/09/2017 00:00:00', 'DD/MM/YYYY HH24:MI:SS'),
             2016,
             'ILA500',
             SYSDATE);

COMMIT;