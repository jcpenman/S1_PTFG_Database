ALTER TABLE ILA500.COURSE_TYPE
 DROP PRIMARY KEY CASCADE;

DROP TABLE ILA500.COURSE_TYPE CASCADE CONSTRAINTS;

CREATE TABLE ILA500.COURSE_TYPE
(
  COURSE_TYPE_ID     NUMBER(10)                 NOT NULL,
  BACS_PAYMENT_DATE  DATE                       NOT NULL,
  COURSE_TYPE_DESC   VARCHAR2(20 BYTE)          NOT NULL,
  FEE_CUT_OFF_DATE   DATE                       NOT NULL,
  FEE_PERIOD_START   DATE                       NOT NULL,
  FEE_PERIOD_END     DATE                       NOT NULL,
  SUBMITTED_DATE     DATE                       NOT NULL,
  BATCH_RUN_DATE     DATE,
  SESSION_YEAR       NUMBER(4)                  NOT NULL,
  LAST_UPDATED_BY    VARCHAR2(15 BYTE)          DEFAULT USER                  NOT NULL,
  LAST_UPDATED_ON    DATE                       DEFAULT SYSDATE               NOT NULL
)
TABLESPACE USERS
RESULT_CACHE (MODE DEFAULT)
PCTUSED    0
PCTFREE    10
INITRANS   1
MAXTRANS   255
STORAGE    (
            INITIAL          64K
            NEXT             1M
            MINEXTENTS       1
            MAXEXTENTS       UNLIMITED
            PCTINCREASE      0
            BUFFER_POOL      DEFAULT
            FLASH_CACHE      DEFAULT
            CELL_FLASH_CACHE DEFAULT
           )
LOGGING 
NOCOMPRESS 
NOCACHE
NOPARALLEL
MONITORING;

COMMENT ON TABLE ILA500.COURSE_TYPE IS 'Table containing ILA500 Course Type Info';

COMMENT ON COLUMN ILA500.COURSE_TYPE.COURSE_TYPE_ID IS 'Unique identifier for each course type';

COMMENT ON COLUMN ILA500.COURSE_TYPE.BACS_PAYMENT_DATE IS 'The date the course fees will be paid';

COMMENT ON COLUMN ILA500.COURSE_TYPE.COURSE_TYPE_DESC IS 'The course types is defined by when the fees will be paid ie January, April, July or October';

COMMENT ON COLUMN ILA500.COURSE_TYPE.FEE_CUT_OFF_DATE IS 'Cut off date for courses to get into the fees run';

COMMENT ON COLUMN ILA500.COURSE_TYPE.FEE_PERIOD_START IS 'There is a fee cut off date for courses starting between this date and the fee period end date';

COMMENT ON COLUMN ILA500.COURSE_TYPE.FEE_PERIOD_END IS 'There is a fee cut off date for courses starting between the fee period start date and this date';

COMMENT ON COLUMN ILA500.COURSE_TYPE.SUBMITTED_DATE IS 'Date fee payments submitted';

COMMENT ON COLUMN ILA500.COURSE_TYPE.SESSION_YEAR IS 'This field is used to store the SESSION_YEAR each course type relates to';

COMMENT ON COLUMN ILA500.COURSE_TYPE.LAST_UPDATED_BY IS 'The user to last update or insert a row on the course_type table';

COMMENT ON COLUMN ILA500.COURSE_TYPE.LAST_UPDATED_ON IS 'The date of the latest update or insert on the course_type table';



CREATE UNIQUE INDEX ILA500.COURSE_TYPE_PK ON ILA500.COURSE_TYPE
(COURSE_TYPE_ID)
LOGGING
TABLESPACE USERS
PCTFREE    10
INITRANS   2
MAXTRANS   255
STORAGE    (
            INITIAL          64K
            NEXT             1M
            MINEXTENTS       1
            MAXEXTENTS       UNLIMITED
            PCTINCREASE      0
            BUFFER_POOL      DEFAULT
            FLASH_CACHE      DEFAULT
            CELL_FLASH_CACHE DEFAULT
           )
NOPARALLEL;


CREATE OR REPLACE TRIGGER ILA500.COU_TYPE_IUD
   AFTER DELETE OR INSERT OR UPDATE OF course_type_id,
                                       bacs_payment_date,
                                       course_type_desc,
                                       fee_cut_off_date,
                                       fee_period_start,
                                       fee_period_end,
                                       submitted_date,
                                       batch_run_date,
                                       SESSION_YEAR,
                                       last_updated_by
   ON ila500.course_type
   FOR EACH ROW
DECLARE
   p_aud_date      DATE                               := SYSDATE;
   p_column_name   course_type_aud.column_name%TYPE   := NULL;
   p_primary_key   course_type_aud.primary_key%TYPE   := :OLD.course_type_id;
   p_old           course_type_aud.OLD%TYPE           := NULL;
   p_new           course_type_aud.NEW%TYPE           := NULL;
   p_action        course_type_aud.action%TYPE        := NULL;
   p_username      course_type_aud.username%TYPE      := :NEW.last_updated_by;
BEGIN
   IF DELETING
   THEN
      p_action := 'D';
      p_username := :OLD.last_updated_by;
   ELSIF INSERTING
   THEN
      p_action := 'I';
      p_primary_key := :NEW.course_type_id;
   ELSIF UPDATING
   THEN
      p_action := 'U';
   END IF;

   p_column_name := 'COURSE_TYPE_ID';
   p_old := :OLD.course_type_id;
   p_new := :NEW.course_type_id;
   pk_pop_aud.ins_cou_type_aud (p_aud_date,
                                p_column_name,
                                p_primary_key,
                                p_old,
                                p_new,
                                p_action,
                                p_username
                               );
   p_column_name := 'BACS_PAYMENT_DATE';
   p_old := :OLD.bacs_payment_date;
   p_new := :NEW.bacs_payment_date;
   pk_pop_aud.ins_cou_type_aud (p_aud_date,
                                p_column_name,
                                p_primary_key,
                                p_old,
                                p_new,
                                p_action,
                                p_username
                               );
   p_column_name := 'COURSE_TYPE_DESC';
   p_old := :OLD.course_type_desc;
   p_new := :NEW.course_type_desc;
   pk_pop_aud.ins_cou_type_aud (p_aud_date,
                                p_column_name,
                                p_primary_key,
                                p_old,
                                p_new,
                                p_action,
                                p_username
                               );
   p_column_name := 'FEE_CUT_OFF_DATE';
   p_old := :OLD.fee_cut_off_date;
   p_new := :NEW.fee_cut_off_date;
   pk_pop_aud.ins_cou_type_aud (p_aud_date,
                                p_column_name,
                                p_primary_key,
                                p_old,
                                p_new,
                                p_action,
                                p_username
                               );
   p_column_name := 'FEE_PERIOD_START';
   p_old := :OLD.fee_period_start;
   p_new := :NEW.fee_period_start;
   pk_pop_aud.ins_cou_type_aud (p_aud_date,
                                p_column_name,
                                p_primary_key,
                                p_old,
                                p_new,
                                p_action,
                                p_username
                               );
   p_column_name := 'FEE_PERIOD_END';
   p_old := :OLD.fee_period_end;
   p_new := :NEW.fee_period_end;
   pk_pop_aud.ins_cou_type_aud (p_aud_date,
                                p_column_name,
                                p_primary_key,
                                p_old,
                                p_new,
                                p_action,
                                p_username
                               );
   p_column_name := 'SUBMITTED_DATE';
   p_old := :OLD.submitted_date;
   p_new := :NEW.submitted_date;
   pk_pop_aud.ins_cou_type_aud (p_aud_date,
                                p_column_name,
                                p_primary_key,
                                p_old,
                                p_new,
                                p_action,
                                p_username
                               );
   p_column_name := 'BATCH_RUN_DATE';
   p_old := :OLD.batch_run_date;
   p_new := :NEW.batch_run_date;
   pk_pop_aud.ins_cou_type_aud (p_aud_date,
                                p_column_name,
                                p_primary_key,
                                p_old,
                                p_new,
                                p_action,
                                p_username
                               );
   p_column_name := 'SESSION_YEAR';
   p_old := :OLD.batch_run_date;
   p_new := :NEW.batch_run_date;
   pk_pop_aud.ins_cou_type_aud (p_aud_date,
                                p_column_name,
                                p_primary_key,
                                p_old,
                                p_new,
                                p_action,
                                p_username
                               );
   p_column_name := 'LAST_UPDATED_BY';
   p_old := :OLD.last_updated_by;
   p_new := :NEW.last_updated_by;
   pk_pop_aud.ins_cou_type_aud (p_aud_date,
                                p_column_name,
                                p_primary_key,
                                p_old,
                                p_new,
                                p_action,
                                p_username
                               );
END cou_type_iud;
/


CREATE OR REPLACE TRIGGER ILA500.TRIG_COURSE_TYPE_SEQ BEFORE INSERT ON ILA500.COURSE_TYPE
FOR EACH ROW
BEGIN
SELECT course_type_id_seq.NEXTVAL into :new.course_type_id FROM dual;
END;
/


DROP PUBLIC SYNONYM COURSE_TYPE;

CREATE OR REPLACE PUBLIC SYNONYM COURSE_TYPE FOR ILA500.COURSE_TYPE;


ALTER TABLE ILA500.COURSE_TYPE ADD (
  CONSTRAINT COURSE_TYPE_PK
  PRIMARY KEY
  (COURSE_TYPE_ID)
  USING INDEX ILA500.COURSE_TYPE_PK
  ENABLE VALIDATE);

GRANT ALTER, DELETE, INSERT, SELECT, UPDATE, ON COMMIT REFRESH, QUERY REWRITE ON ILA500.COURSE_TYPE TO EDM_USER;
