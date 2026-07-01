ALTER TABLE ILA500.TITLE
 DROP PRIMARY KEY CASCADE;

DROP TABLE ILA500.TITLE CASCADE CONSTRAINTS;

CREATE TABLE ILA500.TITLE
(
  TITLE_ID         NUMBER(10)                   NOT NULL,
  DESCRIPTION      VARCHAR2(15 BYTE)            NOT NULL,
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

COMMENT ON TABLE ILA500.TITLE IS 'Table holding the title options of ILA500 applicants';

COMMENT ON COLUMN ILA500.TITLE.TITLE_ID IS 'Unique identifier for each title ';

COMMENT ON COLUMN ILA500.TITLE.DESCRIPTION IS 'Description of each title ';

COMMENT ON COLUMN ILA500.TITLE.LAST_UPDATED_BY IS 'The user to last update or insert a row on the title table';

COMMENT ON COLUMN ILA500.TITLE.LAST_UPDATED_ON IS 'The date of the latest update or insert on the title table';



CREATE UNIQUE INDEX ILA500.TITLE_PK ON ILA500.TITLE
(TITLE_ID)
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


CREATE OR REPLACE TRIGGER ILA500.TITLE_IUD
   AFTER DELETE OR INSERT OR UPDATE OF title_id, description, last_updated_by
   ON ILA500.TITLE    FOR EACH ROW
DECLARE
   p_aud_date      DATE                         := SYSDATE;
   p_column_name   title_aud.column_name%TYPE   := NULL;
   p_primary_key   title_aud.primary_key%TYPE   := :OLD.title_id;
   p_old           title_aud.OLD%TYPE           := NULL;
   p_new           title_aud.NEW%TYPE           := NULL;
   p_action        title_aud.action%TYPE        := NULL;
   p_username      title_aud.username%TYPE      := :NEW.last_updated_by;
BEGIN
   IF DELETING
   THEN
      p_action := 'D';
      p_username := :old.last_updated_by;
   ELSIF INSERTING
   THEN
      p_action := 'I';
      p_primary_key := :NEW.title_id;
   ELSIF UPDATING
   THEN
      p_action := 'U';
   END IF;

   p_column_name := 'TITLE_ID';
   p_old := :OLD.title_id;
   p_new := :NEW.title_id;
   pk_pop_aud.ins_title_aud (p_aud_date,
                             p_column_name,
                             p_primary_key,
                             p_old,
                             p_new,
                             p_action,
                             p_username
                            );
   p_column_name := 'DESCRIPTION';
   p_old := :OLD.description;
   p_new := :NEW.description;
   pk_pop_aud.ins_title_aud (p_aud_date,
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
   pk_pop_aud.ins_title_aud (p_aud_date,
                             p_column_name,
                             p_primary_key,
                             p_old,
                             p_new,
                             p_action,
                             p_username
                            );
END title_iud;
/


DROP PUBLIC SYNONYM TITLE;

CREATE OR REPLACE PUBLIC SYNONYM TITLE FOR ILA500.TITLE;


ALTER TABLE ILA500.TITLE ADD (
  CONSTRAINT TITLE_PK
  PRIMARY KEY
  (TITLE_ID)
  USING INDEX ILA500.TITLE_PK
  ENABLE VALIDATE);

GRANT ALTER, DELETE, INSERT, SELECT, UPDATE, ON COMMIT REFRESH, QUERY REWRITE ON ILA500.TITLE TO EDM_USER;

GRANT SELECT ON ILA500.TITLE TO ILA500_SELECT;

GRANT INSERT, SELECT ON ILA500.TITLE TO ILA500_SINSERT;

GRANT DELETE, INSERT, SELECT, UPDATE ON ILA500.TITLE TO ILA500_SIUD;

GRANT ALTER, DELETE, INDEX, INSERT, REFERENCES, SELECT, UPDATE, ON COMMIT REFRESH, QUERY REWRITE, DEBUG, FLASHBACK ON ILA500.TITLE TO U207511;
