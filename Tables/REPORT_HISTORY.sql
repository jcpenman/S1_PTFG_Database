ALTER TABLE ILA500.REPORT_HISTORY
 DROP PRIMARY KEY CASCADE;

DROP TABLE ILA500.REPORT_HISTORY CASCADE CONSTRAINTS;

CREATE TABLE ILA500.REPORT_HISTORY
(
  REP_HIST_ID      NUMBER(10)                   NOT NULL,
  PROVIDER_ID      VARCHAR2(10 BYTE)            NOT NULL,
  REPORT_TYPE      VARCHAR2(20 BYTE)            NOT NULL,
  DATE_OF_REPORT   DATE                         NOT NULL,
  LAST_UPDATED_BY  VARCHAR2(15 BYTE)            DEFAULT USER                  NOT NULL,
  LAST_UPDATED_ON  DATE                         DEFAULT SYSDATE               NOT NULL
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

COMMENT ON TABLE ILA500.REPORT_HISTORY IS 'Table holding a history of all the reports generated for ILA500';

COMMENT ON COLUMN ILA500.REPORT_HISTORY.REP_HIST_ID IS 'The unique identifier of the report';

COMMENT ON COLUMN ILA500.REPORT_HISTORY.PROVIDER_ID IS 'The unique identifier of the provider';

COMMENT ON COLUMN ILA500.REPORT_HISTORY.REPORT_TYPE IS 'The type of report produced ';

COMMENT ON COLUMN ILA500.REPORT_HISTORY.DATE_OF_REPORT IS 'The date the report was produced';

COMMENT ON COLUMN ILA500.REPORT_HISTORY.LAST_UPDATED_BY IS 'The user to last update or insert a row on the report_history table';

COMMENT ON COLUMN ILA500.REPORT_HISTORY.LAST_UPDATED_ON IS 'The date of the latest update or insert on the report_history table';



CREATE UNIQUE INDEX ILA500.REPORT_HISTORY_PK ON ILA500.REPORT_HISTORY
(REP_HIST_ID)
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


CREATE OR REPLACE TRIGGER ILA500.REP_HIST_IUD
   AFTER DELETE OR INSERT OR UPDATE OF rep_hist_id,
                                       provider_id,
                                       report_type,
                                       date_of_report,
                                       last_updated_by
   ON ILA500.REPORT_HISTORY    FOR EACH ROW
DECLARE
   p_aud_date      DATE                                  := SYSDATE;
   p_column_name   report_history_aud.column_name%TYPE   := NULL;
   p_primary_key   report_history_aud.primary_key%TYPE   := :OLD.rep_hist_id;
   p_old           report_history_aud.OLD%TYPE           := NULL;
   p_new           report_history_aud.NEW%TYPE           := NULL;
   p_action        report_history_aud.action%TYPE        := NULL;
   p_username      report_history_aud.username%TYPE      := :NEW.last_updated_by;
BEGIN
   IF DELETING
   THEN
      p_action := 'D';
      p_username := :OLD.last_updated_by;
   ELSIF INSERTING
   THEN
      p_action := 'I';
      p_primary_key := :NEW.rep_hist_id;
   ELSIF UPDATING
   THEN
      p_action := 'U';
   END IF;

   p_column_name := 'REP_HIST_ID';
   p_old := :OLD.rep_hist_id;
   p_new := :NEW.rep_hist_id;
   pk_pop_aud.ins_rep_hist_aud (p_aud_date,
                                p_column_name,
                                p_primary_key,
                                p_old,
                                p_new,
                                p_action,
                                p_username
                               );
   p_column_name := 'PROVIDER_ID';
   p_old := :OLD.provider_id;
   p_new := :NEW.provider_id;
   pk_pop_aud.ins_rep_hist_aud (p_aud_date,
                                p_column_name,
                                p_primary_key,
                                p_old,
                                p_new,
                                p_action,
                                p_username
                               );
   p_column_name := 'REPORT_TYPE';
   p_old := :OLD.report_type;
   p_new := :NEW.report_type;
   pk_pop_aud.ins_rep_hist_aud (p_aud_date,
                                p_column_name,
                                p_primary_key,
                                p_old,
                                p_new,
                                p_action,
                                p_username
                               );
   p_column_name := 'DATE_OF_REPORT';
   p_old := :OLD.date_of_report;
   p_new := :NEW.date_of_report;
   pk_pop_aud.ins_rep_hist_aud (p_aud_date,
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
   pk_pop_aud.ins_rep_hist_aud (p_aud_date,
                                p_column_name,
                                p_primary_key,
                                p_old,
                                p_new,
                                p_action,
                                p_username
                               );
END rep_hist_iud;
/


DROP PUBLIC SYNONYM REPORT_HISTORY;

CREATE OR REPLACE PUBLIC SYNONYM REPORT_HISTORY FOR ILA500.REPORT_HISTORY;


ALTER TABLE ILA500.REPORT_HISTORY ADD (
  CONSTRAINT REPORT_HISTORY_PK
  PRIMARY KEY
  (REP_HIST_ID)
  USING INDEX ILA500.REPORT_HISTORY_PK
  ENABLE VALIDATE);

GRANT ALTER, DELETE, INSERT, SELECT, UPDATE, ON COMMIT REFRESH, QUERY REWRITE ON ILA500.REPORT_HISTORY TO EDM_USER;

GRANT SELECT ON ILA500.REPORT_HISTORY TO ILA500_SELECT;

GRANT INSERT, SELECT ON ILA500.REPORT_HISTORY TO ILA500_SINSERT;

GRANT DELETE, INSERT, SELECT, UPDATE ON ILA500.REPORT_HISTORY TO ILA500_SIUD;

GRANT ALTER, DELETE, INDEX, INSERT, REFERENCES, SELECT, UPDATE, ON COMMIT REFRESH, QUERY REWRITE, DEBUG, FLASHBACK ON ILA500.REPORT_HISTORY TO U207511;
