ALTER TABLE ILA500.NOTE_TYPE
 DROP PRIMARY KEY CASCADE;

DROP TABLE ILA500.NOTE_TYPE CASCADE CONSTRAINTS;

CREATE TABLE ILA500.NOTE_TYPE
(
  NOTE_TYPE_ID     NUMBER(10)                   NOT NULL,
  DESCRIPTION      VARCHAR2(25 BYTE)            NOT NULL,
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

COMMENT ON COLUMN ILA500.NOTE_TYPE.NOTE_TYPE_ID IS 'Unique 4 digit number for document';

COMMENT ON COLUMN ILA500.NOTE_TYPE.DESCRIPTION IS 'Description of note type';



CREATE UNIQUE INDEX ILA500.NOTE_TYPE_PK ON ILA500.NOTE_TYPE
(NOTE_TYPE_ID)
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


CREATE OR REPLACE TRIGGER ILA500.NOTE_TYPE_IUD
   AFTER DELETE OR INSERT OR UPDATE OF note_type_id, description, last_updated_by
   ON ILA500.NOTE_TYPE    FOR EACH ROW
DECLARE
   p_aud_date      DATE                             := SYSDATE;
   p_column_name   note_type_aud.column_name%TYPE   := NULL;
   p_primary_key   note_type_aud.primary_key%TYPE   := :OLD.note_type_id;
   p_old           note_type_aud.OLD%TYPE           := NULL;
   p_new           note_type_aud.NEW%TYPE           := NULL;
   p_action        note_type_aud.action%TYPE        := NULL;
   p_username      note_type_aud.username%TYPE      := :NEW.last_updated_by;
BEGIN
   IF DELETING
   THEN
      p_action := 'D';
      p_username := :OLD.last_updated_by;
   ELSIF INSERTING
   THEN
      p_action := 'I';
      p_primary_key := :NEW.note_type_id;
   ELSIF UPDATING
   THEN
      p_action := 'U';
   END IF;

   p_column_name := 'NOTE_TYPE_ID';
   p_old := :OLD.note_type_id;
   p_new := :NEW.note_type_id;
   pk_pop_aud.ins_note_type_aud (p_aud_date,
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
   pk_pop_aud.ins_note_type_aud (p_aud_date,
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
   pk_pop_aud.ins_note_type_aud (p_aud_date,
                                 p_column_name,
                                 p_primary_key,
                                 p_old,
                                 p_new,
                                 p_action,
                                 p_username
                                );
END note_type_iud;
/


CREATE OR REPLACE TRIGGER ILA500.TRIG_NOTE_TYPE_SEQ BEFORE INSERT ON ILA500.NOTE_TYPE
FOR EACH ROW
BEGIN
SELECT note_type_id_seq.NEXTVAL into :new.note_type_id FROM dual;
END;
/


DROP PUBLIC SYNONYM NOTE_TYPE;

CREATE OR REPLACE PUBLIC SYNONYM NOTE_TYPE FOR ILA500.NOTE_TYPE;


ALTER TABLE ILA500.NOTE_TYPE ADD (
  CONSTRAINT NOTE_TYPE_PK
  PRIMARY KEY
  (NOTE_TYPE_ID)
  USING INDEX ILA500.NOTE_TYPE_PK
  ENABLE VALIDATE);

GRANT ALTER, DELETE, INSERT, SELECT, UPDATE, ON COMMIT REFRESH, QUERY REWRITE ON ILA500.NOTE_TYPE TO EDM_USER;

GRANT SELECT ON ILA500.NOTE_TYPE TO ILA500_SELECT;

GRANT INSERT, SELECT ON ILA500.NOTE_TYPE TO ILA500_SINSERT;

GRANT DELETE, INSERT, SELECT, UPDATE ON ILA500.NOTE_TYPE TO ILA500_SIUD;

GRANT ALTER, DELETE, INDEX, INSERT, REFERENCES, SELECT, UPDATE, ON COMMIT REFRESH, QUERY REWRITE, DEBUG, FLASHBACK ON ILA500.NOTE_TYPE TO U207511;
