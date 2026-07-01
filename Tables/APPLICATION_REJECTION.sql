ALTER TABLE ILA500.APPLICATION_REJECTION
 DROP PRIMARY KEY CASCADE;

DROP TABLE ILA500.APPLICATION_REJECTION CASCADE CONSTRAINTS;

CREATE TABLE ILA500.APPLICATION_REJECTION
(
  APPLICATION_REJECTION_ID    NUMBER(10)        NOT NULL,
  REJECTION_REASON            VARCHAR2(30 BYTE) NOT NULL,
  APPLICATION_REJECTION_DESC  VARCHAR2(200 BYTE) NOT NULL,
  LAST_UPDATED_BY             VARCHAR2(15 BYTE) DEFAULT USER NOT NULL,
  LAST_UPDATED_ON             DATE              DEFAULT SYSDATE               NOT NULL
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

COMMENT ON TABLE ILA500.APPLICATION_REJECTION IS 'Table containing the reasons for rejecting an ILA500 application.';

COMMENT ON COLUMN ILA500.APPLICATION_REJECTION.APPLICATION_REJECTION_ID IS 'Unique identifier for each application rejection reason';

COMMENT ON COLUMN ILA500.APPLICATION_REJECTION.REJECTION_REASON IS 'Reason for rejecting ILA500 application';

COMMENT ON COLUMN ILA500.APPLICATION_REJECTION.APPLICATION_REJECTION_DESC IS 'Description of the rejection reason';

COMMENT ON COLUMN ILA500.APPLICATION_REJECTION.LAST_UPDATED_BY IS 'The user to last update or insert a row on the application_rejection table';

COMMENT ON COLUMN ILA500.APPLICATION_REJECTION.LAST_UPDATED_ON IS 'The date of the latest update or insert on the application_rejection table';



CREATE UNIQUE INDEX ILA500.APPLICATION_REJECTION_PK ON ILA500.APPLICATION_REJECTION
(APPLICATION_REJECTION_ID)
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


CREATE OR REPLACE TRIGGER ILA500.APP_REJ_IUD
   AFTER DELETE OR INSERT OR UPDATE OF application_rejection_id,
                                       rejection_reason,
                                       application_rejection_desc,
                                       last_updated_by
   ON ILA500.APPLICATION_REJECTION    FOR EACH ROW
DECLARE
   p_aud_date      DATE                                         := SYSDATE;
   p_column_name   application_rejection_aud.column_name%TYPE   := NULL;
   p_primary_key   application_rejection_aud.primary_key%TYPE
                                             := :OLD.application_rejection_id;
   p_old           application_rejection_aud.OLD%TYPE           := NULL;
   p_new           application_rejection_aud.NEW%TYPE           := NULL;
   p_action        application_rejection_aud.action%TYPE        := NULL;
   p_username      application_rejection_aud.username%TYPE      := :NEW.last_updated_by;
BEGIN
   IF DELETING
   THEN
      p_action := 'D';
      p_username := :OLD.last_updated_by;
   ELSIF INSERTING
   THEN
      p_action := 'I';
      p_primary_key := :NEW.application_rejection_id;
   ELSIF UPDATING
   THEN
      p_action := 'U';
   END IF;

   p_column_name := 'APPLICATION_REJECTION_ID';
   p_old := :OLD.application_rejection_id;
   p_new := :NEW.application_rejection_id;
   pk_pop_aud.ins_app_rej_aud (p_aud_date,
                               p_column_name,
                               p_primary_key,
                               p_old,
                               p_new,
                               p_action,
                               p_username
                              );
   p_column_name := 'REJECTION_REASON';
   p_old := :OLD.rejection_reason;
   p_new := :NEW.rejection_reason;
   pk_pop_aud.ins_app_rej_aud (p_aud_date,
                               p_column_name,
                               p_primary_key,
                               p_old,
                               p_new,
                               p_action,
                               p_username
                              );
   p_column_name := 'APPLICATION_REJECTION_DESC';
   p_old := :OLD.application_rejection_desc;
   p_new := :NEW.application_rejection_desc;
   pk_pop_aud.ins_app_rej_aud (p_aud_date,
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
   pk_pop_aud.ins_app_rej_aud (p_aud_date,
                               p_column_name,
                               p_primary_key,
                               p_old,
                               p_new,
                               p_action,
                               p_username
                              );
END app_rej_iud;
/


DROP PUBLIC SYNONYM APPLICATION_REJECTION;

CREATE OR REPLACE PUBLIC SYNONYM APPLICATION_REJECTION FOR ILA500.APPLICATION_REJECTION;


ALTER TABLE ILA500.APPLICATION_REJECTION ADD (
  CONSTRAINT APPLICATION_REJECTION_PK
  PRIMARY KEY
  (APPLICATION_REJECTION_ID)
  USING INDEX ILA500.APPLICATION_REJECTION_PK
  ENABLE VALIDATE);

GRANT ALTER, DELETE, INSERT, SELECT, UPDATE, ON COMMIT REFRESH, QUERY REWRITE ON ILA500.APPLICATION_REJECTION TO EDM_USER;

GRANT SELECT ON ILA500.APPLICATION_REJECTION TO ILA500_SELECT;

GRANT INSERT, SELECT ON ILA500.APPLICATION_REJECTION TO ILA500_SINSERT;

GRANT DELETE, INSERT, SELECT, UPDATE ON ILA500.APPLICATION_REJECTION TO ILA500_SIUD;

GRANT ALTER, DELETE, INDEX, INSERT, REFERENCES, SELECT, UPDATE, ON COMMIT REFRESH, QUERY REWRITE, DEBUG, FLASHBACK ON ILA500.APPLICATION_REJECTION TO U207511;
