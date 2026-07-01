ALTER TABLE ILA500.APPLICATION_STATUS
 DROP PRIMARY KEY CASCADE;

DROP TABLE ILA500.APPLICATION_STATUS CASCADE CONSTRAINTS;

CREATE TABLE ILA500.APPLICATION_STATUS
(
  APPLICATION_STATUS_ID    NUMBER(10)           NOT NULL,
  STATUS                   VARCHAR2(20 BYTE)    NOT NULL,
  APPLICATION_STATUS_DESC  VARCHAR2(200 BYTE)   NOT NULL,
  LAST_UPDATED_BY          VARCHAR2(15 BYTE)    DEFAULT USER                  NOT NULL,
  LAST_UPDATED_ON          DATE                 DEFAULT SYSDATE               NOT NULL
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

COMMENT ON TABLE ILA500.APPLICATION_STATUS IS 'Table containing the status of an ILA500 application';

COMMENT ON COLUMN ILA500.APPLICATION_STATUS.APPLICATION_STATUS_ID IS 'Unique identifier for each application status';

COMMENT ON COLUMN ILA500.APPLICATION_STATUS.STATUS IS 'The status of the application';

COMMENT ON COLUMN ILA500.APPLICATION_STATUS.APPLICATION_STATUS_DESC IS 'A description of the application status';

COMMENT ON COLUMN ILA500.APPLICATION_STATUS.LAST_UPDATED_BY IS 'The user to last update or insert a row on the application_status table';

COMMENT ON COLUMN ILA500.APPLICATION_STATUS.LAST_UPDATED_ON IS 'The date of the latest update or insert on the application_status table';



CREATE UNIQUE INDEX ILA500.APPLICATION_STATUS_PK ON ILA500.APPLICATION_STATUS
(APPLICATION_STATUS_ID)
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


CREATE OR REPLACE TRIGGER ILA500.APP_STAT_IUD
   AFTER DELETE OR INSERT OR UPDATE OF application_status_id,
                                       status,
                                       application_status_desc,
                                       last_updated_by
   ON ILA500.APPLICATION_STATUS    FOR EACH ROW
DECLARE
   p_aud_date      DATE                                      := SYSDATE;
   p_column_name   application_status_aud.column_name%TYPE   := NULL;
   p_primary_key   application_status_aud.primary_key%TYPE
                                                := :OLD.application_status_id;
   p_old           application_status_aud.OLD%TYPE           := NULL;
   p_new           application_status_aud.NEW%TYPE           := NULL;
   p_action        application_status_aud.action%TYPE        := NULL;
   p_username      application_status_aud.username%TYPE      := :NEW.last_updated_by;
BEGIN
   IF DELETING
   THEN
      p_action := 'D';
      p_username := :OLD.last_updated_by;
   ELSIF INSERTING
   THEN
      p_action := 'I';
      p_primary_key := :NEW.application_status_id;
   ELSIF UPDATING
   THEN
      p_action := 'U';
   END IF;

   p_column_name := 'APPLICATION_STATUS_ID';
   p_old := :OLD.application_status_id;
   p_new := :NEW.application_status_id;
   pk_pop_aud.ins_app_stat_aud (p_aud_date,
                                p_column_name,
                                p_primary_key,
                                p_old,
                                p_new,
                                p_action,
                                p_username
                               );
   p_column_name := 'STATUS';
   p_old := :OLD.status;
   p_new := :NEW.status;
   pk_pop_aud.ins_app_stat_aud (p_aud_date,
                                p_column_name,
                                p_primary_key,
                                p_old,
                                p_new,
                                p_action,
                                p_username
                               );
   p_column_name := 'APPLICATION_STATUS_DESC';
   p_old := :OLD.application_status_desc;
   p_new := :NEW.application_status_desc;
   pk_pop_aud.ins_app_stat_aud (p_aud_date,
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
   pk_pop_aud.ins_app_stat_aud (p_aud_date,
                                p_column_name,
                                p_primary_key,
                                p_old,
                                p_new,
                                p_action,
                                p_username
                               );
END app_stat_iud;
/


DROP PUBLIC SYNONYM APPLICATION_STATUS;

CREATE OR REPLACE PUBLIC SYNONYM APPLICATION_STATUS FOR ILA500.APPLICATION_STATUS;


ALTER TABLE ILA500.APPLICATION_STATUS ADD (
  CONSTRAINT APPLICATION_STATUS_PK
  PRIMARY KEY
  (APPLICATION_STATUS_ID)
  USING INDEX ILA500.APPLICATION_STATUS_PK
  ENABLE VALIDATE);

GRANT ALTER, DELETE, INSERT, SELECT, UPDATE, ON COMMIT REFRESH, QUERY REWRITE ON ILA500.APPLICATION_STATUS TO EDM_USER;

GRANT SELECT ON ILA500.APPLICATION_STATUS TO ILA500_SELECT;

GRANT INSERT, SELECT ON ILA500.APPLICATION_STATUS TO ILA500_SINSERT;

GRANT DELETE, INSERT, SELECT, UPDATE ON ILA500.APPLICATION_STATUS TO ILA500_SIUD;

GRANT ALTER, DELETE, INDEX, INSERT, REFERENCES, SELECT, UPDATE, ON COMMIT REFRESH, QUERY REWRITE, DEBUG, FLASHBACK ON ILA500.APPLICATION_STATUS TO U207511;
