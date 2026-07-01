ALTER TABLE ILA500.BACS_RUN
 DROP PRIMARY KEY CASCADE;

DROP TABLE ILA500.BACS_RUN CASCADE CONSTRAINTS;

CREATE TABLE ILA500.BACS_RUN
(
  BACS_RUN_ID      NUMBER                       NOT NULL,
  BACS_RUN_DATE    DATE                         NOT NULL,
  BACS_RUN_NAME    VARCHAR2(25 BYTE)            NOT NULL,
  LAST_UPDATED_BY  VARCHAR2(25 BYTE)            DEFAULT USER                  NOT NULL,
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

COMMENT ON COLUMN ILA500.BACS_RUN.BACS_RUN_ID IS 'Unique bacs run identifier';

COMMENT ON COLUMN ILA500.BACS_RUN.BACS_RUN_DATE IS 'Date of the bacs run';

COMMENT ON COLUMN ILA500.BACS_RUN.BACS_RUN_NAME IS 'Description of the bacs run';



CREATE UNIQUE INDEX ILA500.BACS_RUN_PK ON ILA500.BACS_RUN
(BACS_RUN_ID)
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


CREATE OR REPLACE TRIGGER ILA500.BACS_RUN_IUD
   AFTER DELETE OR INSERT OR UPDATE OF bacs_run_id,
                                       bacs_run_date,
                                       bacs_run_name,
                                       last_updated_by
   ON ILA500.BACS_RUN    FOR EACH ROW
DECLARE
   p_aud_date      DATE                            := SYSDATE;
   p_column_name   bacs_run_aud.column_name%TYPE   := NULL;
   p_primary_key   bacs_run_aud.primary_key%TYPE   := :OLD.bacs_run_id;
   p_old           bacs_run_aud.OLD%TYPE           := NULL;
   p_new           bacs_run_aud.NEW%TYPE           := NULL;
   p_action        bacs_run_aud.action%TYPE        := NULL;
   p_username      bacs_run_aud.username%TYPE      := :NEW.last_updated_by;
BEGIN
   IF DELETING
   THEN
      p_action := 'D';
      p_username := :OLD.last_updated_by;
   ELSIF INSERTING
   THEN
      p_action := 'I';
      p_primary_key := :NEW.bacs_run_id;
   ELSIF UPDATING
   THEN
      p_action := 'U';
   END IF;

   p_column_name := 'BACS_RUN_ID';
   p_old := :OLD.bacs_run_id;
   p_new := :NEW.bacs_run_id;
   pk_pop_aud.ins_bacs_run_aud (p_aud_date,
                                p_column_name,
                                p_primary_key,
                                p_old,
                                p_new,
                                p_action,
                                p_username
                               );
   p_column_name := 'BACS_RUN_DATE';
   p_old := :OLD.bacs_run_date;
   p_new := :NEW.bacs_run_date;
   pk_pop_aud.ins_bacs_run_aud (p_aud_date,
                                p_column_name,
                                p_primary_key,
                                p_old,
                                p_new,
                                p_action,
                                p_username
                               );
   p_column_name := 'BACS_RUN_NAME';
   p_old := :OLD.bacs_run_name;
   p_new := :NEW.bacs_run_name;
   pk_pop_aud.ins_bacs_run_aud (p_aud_date,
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
   pk_pop_aud.ins_bacs_run_aud (p_aud_date,
                                p_column_name,
                                p_primary_key,
                                p_old,
                                p_new,
                                p_action,
                                p_username
                               );
END bacs_run_iud;
/


DROP PUBLIC SYNONYM BACS_RUN;

CREATE OR REPLACE PUBLIC SYNONYM BACS_RUN FOR ILA500.BACS_RUN;


ALTER TABLE ILA500.BACS_RUN ADD (
  CONSTRAINT BACS_RUN_PK
  PRIMARY KEY
  (BACS_RUN_ID)
  USING INDEX ILA500.BACS_RUN_PK
  ENABLE VALIDATE);

GRANT ALTER, DELETE, INSERT, SELECT, UPDATE, ON COMMIT REFRESH, QUERY REWRITE ON ILA500.BACS_RUN TO EDM_USER;

GRANT SELECT ON ILA500.BACS_RUN TO ILA500_SELECT;

GRANT INSERT, SELECT ON ILA500.BACS_RUN TO ILA500_SINSERT;

GRANT DELETE, INSERT, SELECT, UPDATE ON ILA500.BACS_RUN TO ILA500_SIUD;

GRANT ALTER, DELETE, INDEX, INSERT, REFERENCES, SELECT, UPDATE, ON COMMIT REFRESH, QUERY REWRITE, DEBUG, FLASHBACK ON ILA500.BACS_RUN TO U207511;
