ALTER TABLE ILA500.APPLICATION_EVIDENCE
 DROP PRIMARY KEY CASCADE;

DROP TABLE ILA500.APPLICATION_EVIDENCE CASCADE CONSTRAINTS;

CREATE TABLE ILA500.APPLICATION_EVIDENCE
(
  EVID_ID          NUMBER(10)                   NOT NULL,
  EVID_DESC        VARCHAR2(25 BYTE)            NOT NULL,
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

COMMENT ON TABLE ILA500.APPLICATION_EVIDENCE IS 'Table holding evidence indicators iro learner application info';

COMMENT ON COLUMN ILA500.APPLICATION_EVIDENCE.EVID_ID IS 'Unique identifier for each evidence scenario';

COMMENT ON COLUMN ILA500.APPLICATION_EVIDENCE.EVID_DESC IS 'A description of whether evidence has been received or requested';

COMMENT ON COLUMN ILA500.APPLICATION_EVIDENCE.LAST_UPDATED_BY IS 'The user to last update or insert a row on the APPLICATION_EVIDENCE table';

COMMENT ON COLUMN ILA500.APPLICATION_EVIDENCE.LAST_UPDATED_ON IS 'The date of the latest update or insert on the APPLICATION_EVIDENCE table';



CREATE UNIQUE INDEX ILA500.APPLICATION_EVIDENCE_PK ON ILA500.APPLICATION_EVIDENCE
(EVID_ID)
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


CREATE OR REPLACE TRIGGER ILA500.APP_EVID_IUD
   AFTER DELETE OR INSERT OR UPDATE OF evid_id, evid_desc, last_updated_by
   ON ILA500.APPLICATION_EVIDENCE    FOR EACH ROW
DECLARE
   p_aud_date      DATE                                        := SYSDATE;
   p_column_name   application_evidence_aud.column_name%TYPE   := NULL;
   p_primary_key   application_evidence_aud.primary_key%TYPE  := :OLD.evid_id;
   p_old           application_evidence_aud.OLD%TYPE           := NULL;
   p_new           application_evidence_aud.NEW%TYPE           := NULL;
   p_action        application_evidence_aud.action%TYPE        := NULL;
   p_username      application_evidence_aud.username%TYPE      := :NEW.last_updated_by;
BEGIN
   IF DELETING
   THEN
      p_action := 'D';
      p_username := :OLD.last_updated_by;
   ELSIF INSERTING
   THEN
      p_action := 'I';
      p_primary_key := :NEW.evid_id;
   ELSIF UPDATING
   THEN
      p_action := 'U';
   END IF;

   p_column_name := 'EVID_ID';
   p_old := :OLD.evid_id;
   p_new := :NEW.evid_id;
   pk_pop_aud.ins_app_evid_aud (p_aud_date,
                           p_column_name,
                           p_primary_key,
                           p_old,
                           p_new,
                           p_action,
                           p_username
                          );
   p_column_name := 'EVID_DESC';
   p_old := :OLD.evid_desc;
   p_new := :NEW.evid_desc;
   pk_pop_aud.ins_app_evid_aud (p_aud_date,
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
   pk_pop_aud.ins_app_evid_aud (p_aud_date,
                           p_column_name,
                           p_primary_key,
                           p_old,
                           p_new,
                           p_action,
                           p_username
                          );
END app_evid_iud;
/


DROP PUBLIC SYNONYM APPLICATION_EVIDENCE;

CREATE OR REPLACE PUBLIC SYNONYM APPLICATION_EVIDENCE FOR ILA500.APPLICATION_EVIDENCE;


ALTER TABLE ILA500.APPLICATION_EVIDENCE ADD (
  CONSTRAINT APPLICATION_EVIDENCEPK
  PRIMARY KEY
  (EVID_ID)
  USING INDEX ILA500.APPLICATION_EVIDENCE_PK
  ENABLE VALIDATE);

GRANT ALTER, DELETE, INSERT, SELECT, UPDATE, ON COMMIT REFRESH, QUERY REWRITE ON ILA500.APPLICATION_EVIDENCE TO EDM_USER;

GRANT SELECT ON ILA500.APPLICATION_EVIDENCE TO ILA500_SELECT;

GRANT INSERT, SELECT ON ILA500.APPLICATION_EVIDENCE TO ILA500_SINSERT;

GRANT DELETE, INSERT, SELECT, UPDATE ON ILA500.APPLICATION_EVIDENCE TO ILA500_SIUD;

GRANT ALTER, DELETE, INDEX, INSERT, REFERENCES, SELECT, UPDATE, ON COMMIT REFRESH, QUERY REWRITE, DEBUG, FLASHBACK ON ILA500.APPLICATION_EVIDENCE TO U207511;
