ALTER TABLE ILA500.CASEWORKER_NOTE
 DROP PRIMARY KEY CASCADE;

DROP TABLE ILA500.CASEWORKER_NOTE CASCADE CONSTRAINTS;

CREATE TABLE ILA500.CASEWORKER_NOTE
(
  CW_NOTE_ID       NUMBER(10)                   NOT NULL,
  SOURCE_TABLE     VARCHAR2(30 BYTE)            NOT NULL,
  PRIMARY_KEY      VARCHAR2(20 BYTE)            NOT NULL,
  NOTE_TYPE_ID     VARCHAR2(14 BYTE)            NOT NULL,
  NOTE_DATE        DATE,
  SESSION_YEAR     NUMBER(4),
  NOTE_TEXT        VARCHAR2(300 BYTE),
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
            INITIAL          128K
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

COMMENT ON TABLE ILA500.CASEWORKER_NOTE IS 'Table holding notes created by the caseworkers for reference';

COMMENT ON COLUMN ILA500.CASEWORKER_NOTE.CW_NOTE_ID IS 'Unique identifier for each caseworker note';

COMMENT ON COLUMN ILA500.CASEWORKER_NOTE.SOURCE_TABLE IS 'The table which the caseworker note refers, eg Learner, provider';

COMMENT ON COLUMN ILA500.CASEWORKER_NOTE.PRIMARY_KEY IS 'The primary key of the source table, eg learner_id, provider_id';

COMMENT ON COLUMN ILA500.CASEWORKER_NOTE.NOTE_TYPE_ID IS 'Unique identifier for the type of note';

COMMENT ON COLUMN ILA500.CASEWORKER_NOTE.NOTE_DATE IS 'The date the note was made';

COMMENT ON COLUMN ILA500.CASEWORKER_NOTE.SESSION_YEAR IS 'The session the note refers to';

COMMENT ON COLUMN ILA500.CASEWORKER_NOTE.NOTE_TEXT IS 'The actual content of the note ';

COMMENT ON COLUMN ILA500.CASEWORKER_NOTE.LAST_UPDATED_BY IS 'The user to last update or insert a row on the caseworker_note table';

COMMENT ON COLUMN ILA500.CASEWORKER_NOTE.LAST_UPDATED_ON IS 'The date of the latest update or insert on the caseworker_note table';



CREATE UNIQUE INDEX ILA500.CASEWORKER_NOTE_PK ON ILA500.CASEWORKER_NOTE
(CW_NOTE_ID)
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


CREATE OR REPLACE TRIGGER ILA500.CASE_NOTE_IUD
   AFTER DELETE OR INSERT OR UPDATE OF cw_note_id,
                                       source_table,
                                       primary_key,
                                       note_type_id,
                                       note_date,
                                       session_year,
                                       note_text,
                                       last_updated_by
   ON ILA500.CASEWORKER_NOTE    FOR EACH ROW
DECLARE
   p_aud_date      DATE                                   := SYSDATE;
   p_column_name   caseworker_note_aud.column_name%TYPE   := NULL;
   p_primary_key   caseworker_note_aud.primary_key%TYPE   := :OLD.cw_note_id;
   p_old           caseworker_note_aud.OLD%TYPE           := NULL;
   p_new           caseworker_note_aud.NEW%TYPE           := NULL;
   p_action        caseworker_note_aud.action%TYPE        := NULL;
   p_username      caseworker_note_aud.username%TYPE      := :NEW.last_updated_by;
BEGIN
   IF DELETING
   THEN
      p_action := 'D';
      p_username := :OLD.last_updated_by;
   ELSIF INSERTING
   THEN
      p_action := 'I';
      p_primary_key := :NEW.cw_note_id;
   ELSIF UPDATING
   THEN
      p_action := 'U';
   END IF;

   p_column_name := 'CW_NOTE_ID';
   p_old := :OLD.cw_note_id;
   p_new := :NEW.cw_note_id;
   pk_pop_aud.ins_case_note_aud (p_aud_date,
                                 p_column_name,
                                 p_primary_key,
                                 p_old,
                                 p_new,
                                 p_action,
                                 p_username
                                );
   p_column_name := 'SOURCE_TABLE';
   p_old := :OLD.source_table;
   p_new := :NEW.source_table;
   pk_pop_aud.ins_case_note_aud (p_aud_date,
                                 p_column_name,
                                 p_primary_key,
                                 p_old,
                                 p_new,
                                 p_action,
                                 p_username
                                );
   p_column_name := 'PRIMARY_KEY';
   p_old := :OLD.primary_key;
   p_new := :NEW.primary_key;
   pk_pop_aud.ins_case_note_aud (p_aud_date,
                                 p_column_name,
                                 p_primary_key,
                                 p_old,
                                 p_new,
                                 p_action,
                                 p_username
                                );
   p_column_name := 'NOTE_TYPE_ID';
   p_old := :OLD.note_type_id;
   p_new := :NEW.note_type_id;
   pk_pop_aud.ins_case_note_aud (p_aud_date,
                                 p_column_name,
                                 p_primary_key,
                                 p_old,
                                 p_new,
                                 p_action,
                                 p_username
                                );
   p_column_name := 'NOTE_DATE';
   p_old := :OLD.note_date;
   p_new := :NEW.note_date;
   pk_pop_aud.ins_case_note_aud (p_aud_date,
                                 p_column_name,
                                 p_primary_key,
                                 p_old,
                                 p_new,
                                 p_action,
                                 p_username
                                );
   p_column_name := 'SESSION_YEAR';
   p_old := :OLD.session_year;
   p_new := :NEW.session_year;
   pk_pop_aud.ins_case_note_aud (p_aud_date,
                                 p_column_name,
                                 p_primary_key,
                                 p_old,
                                 p_new,
                                 p_action,
                                 p_username
                                );
   p_column_name := 'NOTE_TEXT';
   p_old := :OLD.note_text;
   p_new := :NEW.note_text;
   pk_pop_aud.ins_case_note_aud (p_aud_date,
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
   pk_pop_aud.ins_case_note_aud (p_aud_date,
                                 p_column_name,
                                 p_primary_key,
                                 p_old,
                                 p_new,
                                 p_action,
                                 p_username
                                );
END case_note_iud;
/


CREATE OR REPLACE TRIGGER ILA500.TRIG_CASEWORKER_NOTE_SEQ BEFORE INSERT ON ILA500.CASEWORKER_NOTE
FOR EACH ROW
BEGIN
SELECT cw_note_id_seq.NEXTVAL into :new.cw_note_id FROM dual;
END;
/


DROP PUBLIC SYNONYM CASEWORKER_NOTE;

CREATE OR REPLACE PUBLIC SYNONYM CASEWORKER_NOTE FOR ILA500.CASEWORKER_NOTE;


ALTER TABLE ILA500.CASEWORKER_NOTE ADD (
  CONSTRAINT CASEWORKER_NOTE_PK
  PRIMARY KEY
  (CW_NOTE_ID)
  USING INDEX ILA500.CASEWORKER_NOTE_PK
  ENABLE VALIDATE);

GRANT ALTER, DELETE, INSERT, SELECT, UPDATE, ON COMMIT REFRESH, QUERY REWRITE ON ILA500.CASEWORKER_NOTE TO EDM_USER;

GRANT SELECT ON ILA500.CASEWORKER_NOTE TO ILA500_SELECT;

GRANT INSERT, SELECT ON ILA500.CASEWORKER_NOTE TO ILA500_SINSERT;

GRANT DELETE, INSERT, SELECT, UPDATE ON ILA500.CASEWORKER_NOTE TO ILA500_SIUD;

GRANT ALTER, DELETE, INDEX, INSERT, REFERENCES, SELECT, UPDATE, ON COMMIT REFRESH, QUERY REWRITE, DEBUG, FLASHBACK ON ILA500.CASEWORKER_NOTE TO U207511;
