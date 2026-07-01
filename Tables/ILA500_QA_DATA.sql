ALTER TABLE ILA500.ILA500_QA_DATA
 DROP PRIMARY KEY CASCADE;

DROP TABLE ILA500.ILA500_QA_DATA CASCADE CONSTRAINTS;

CREATE TABLE ILA500.ILA500_QA_DATA
(
  USERNAME         VARCHAR2(15 BYTE) CONSTRAINT NN_IQD_USERNAME NOT NULL,
  QA_TYPE          VARCHAR2(1 BYTE) CONSTRAINT NN_IQD_QA_TYPE NOT NULL,
  QA_LEVEL         NUMBER(3)                    DEFAULT 100,
  NO_PROCESSED     NUMBER(7)                    DEFAULT 0,
  NO_QA            NUMBER(7)                    DEFAULT 1,
  NO_FAIL_QA       NUMBER(7)                    DEFAULT 0,
  LAST_UPDATED_BY  VARCHAR2(15 BYTE)            DEFAULT USER CONSTRAINT NN_IQD_LAST_UPDATED_BY NOT NULL,
  LAST_UPDATED_ON  DATE                         DEFAULT SYSDATE CONSTRAINT NN_IQD_LAST_UPDATED_ON NOT NULL
)
TABLESPACE USERS
RESULT_CACHE (MODE DEFAULT)
PCTUSED    0
PCTFREE    10
INITRANS   2
MAXTRANS   255
STORAGE    (
            INITIAL          256K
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

COMMENT ON TABLE ILA500.ILA500_QA_DATA IS 'Table containing the QA data for ILA500';

COMMENT ON COLUMN ILA500.ILA500_QA_DATA.USERNAME IS 'The unique identifier of the user carrying out the QA';

COMMENT ON COLUMN ILA500.ILA500_QA_DATA.QA_TYPE IS 'The type of QA';

COMMENT ON COLUMN ILA500.ILA500_QA_DATA.QA_LEVEL IS 'The level of QA';

COMMENT ON COLUMN ILA500.ILA500_QA_DATA.NO_PROCESSED IS 'A count of how many cases the user has processed';

COMMENT ON COLUMN ILA500.ILA500_QA_DATA.NO_QA IS 'A count for how many cases have gone to QA for the user';

COMMENT ON COLUMN ILA500.ILA500_QA_DATA.NO_FAIL_QA IS 'The number of cases that have failed the QA for the user';

COMMENT ON COLUMN ILA500.ILA500_QA_DATA.LAST_UPDATED_BY IS 'The user to last update or insert a row on the ILA500_QA_DATA table';

COMMENT ON COLUMN ILA500.ILA500_QA_DATA.LAST_UPDATED_ON IS 'The date of the latest update or insert on the ILA500_QA_DATA table';



CREATE UNIQUE INDEX ILA500.P_IQD ON ILA500.ILA500_QA_DATA
(USERNAME)
LOGGING
TABLESPACE USERS
PCTFREE    10
INITRANS   2
MAXTRANS   255
STORAGE    (
            INITIAL          128K
            NEXT             1M
            MINEXTENTS       1
            MAXEXTENTS       UNLIMITED
            PCTINCREASE      0
            BUFFER_POOL      DEFAULT
            FLASH_CACHE      DEFAULT
            CELL_FLASH_CACHE DEFAULT
           )
NOPARALLEL;


CREATE OR REPLACE TRIGGER ILA500.QA_DATA_IUD
   AFTER DELETE OR INSERT OR UPDATE OF username,
                                       qa_type,
                                       qa_level,
                                       no_processed,
                                       no_qa,
                                       no_fail_qa,
                                       last_updated_by
   ON ILA500.ILA500_QA_DATA    FOR EACH ROW
DECLARE
   p_aud_date      DATE                                  := SYSDATE;
   p_column_name   ila500_qa_data_aud.column_name%TYPE   := NULL;
   p_primary_key   ila500_qa_data_aud.primary_key%TYPE   := :OLD.username;
   p_old           ila500_qa_data_aud.OLD%TYPE           := NULL;
   p_new           ila500_qa_data_aud.NEW%TYPE           := NULL;
   p_action        ila500_qa_data_aud.action%TYPE        := NULL;
   p_username      ila500_qa_data_aud.username%TYPE      := :NEW.last_updated_by;
BEGIN
   IF DELETING
   THEN
      p_action := 'D';
      p_username := :OLD.last_updated_by;
   ELSIF INSERTING
   THEN
      p_action := 'I';
      p_primary_key := :NEW.username;
   ELSIF UPDATING
   THEN
      p_action := 'U';
   END IF;

   p_column_name := 'USERNAME';
   p_old := :OLD.username;
   p_new := :NEW.username;
   pk_pop_aud.ins_qa_data_aud (p_aud_date,
                               p_column_name,
                               p_primary_key,
                               p_old,
                               p_new,
                               p_action,
                               p_username
                              );
   p_column_name := 'QA_TYPE';
   p_old := :OLD.qa_type;
   p_new := :NEW.qa_type;
   pk_pop_aud.ins_qa_data_aud (p_aud_date,
                               p_column_name,
                               p_primary_key,
                               p_old,
                               p_new,
                               p_action,
                               p_username
                              );
   p_column_name := 'QA_LEVEL';
   p_old := :OLD.qa_level;
   p_new := :NEW.qa_level;
   pk_pop_aud.ins_qa_data_aud (p_aud_date,
                               p_column_name,
                               p_primary_key,
                               p_old,
                               p_new,
                               p_action,
                               p_username
                              );
   p_column_name := 'NO_PROCESSED';
   p_old := :OLD.no_processed;
   p_new := :NEW.no_processed;
   pk_pop_aud.ins_qa_data_aud (p_aud_date,
                               p_column_name,
                               p_primary_key,
                               p_old,
                               p_new,
                               p_action,
                               p_username
                              );
   p_column_name := 'NO_QA';
   p_old := :OLD.no_qa;
   p_new := :NEW.no_qa;
   pk_pop_aud.ins_qa_data_aud (p_aud_date,
                               p_column_name,
                               p_primary_key,
                               p_old,
                               p_new,
                               p_action,
                               p_username
                              );
   p_column_name := 'NO_FAIL_QA';
   p_old := :OLD.no_fail_qa;
   p_new := :NEW.no_fail_qa;
   pk_pop_aud.ins_qa_data_aud (p_aud_date,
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
   pk_pop_aud.ins_qa_data_aud (p_aud_date,
                               p_column_name,
                               p_primary_key,
                               p_old,
                               p_new,
                               p_action,
                               p_username
                              );
END qa_data_iud;
/


DROP PUBLIC SYNONYM ILA500_QA_DATA;

CREATE OR REPLACE PUBLIC SYNONYM ILA500_QA_DATA FOR ILA500.ILA500_QA_DATA;


ALTER TABLE ILA500.ILA500_QA_DATA ADD (
  CONSTRAINT QATYPES
  CHECK ( QA_TYPE IN('U', 'S'))
  ENABLE VALIDATE,
  CONSTRAINT P_SQD
  PRIMARY KEY
  (USERNAME)
  USING INDEX ILA500.P_IQD
  ENABLE VALIDATE);

GRANT ALTER, DELETE, INSERT, SELECT, UPDATE, ON COMMIT REFRESH, QUERY REWRITE ON ILA500.ILA500_QA_DATA TO EDM_USER;

GRANT SELECT ON ILA500.ILA500_QA_DATA TO ILA500_SELECT;

GRANT INSERT, SELECT ON ILA500.ILA500_QA_DATA TO ILA500_SINSERT;

GRANT DELETE, INSERT, SELECT, UPDATE ON ILA500.ILA500_QA_DATA TO ILA500_SIUD;

GRANT ALTER, DELETE, INDEX, INSERT, REFERENCES, SELECT, UPDATE, ON COMMIT REFRESH, QUERY REWRITE, DEBUG, FLASHBACK ON ILA500.ILA500_QA_DATA TO U207511;
