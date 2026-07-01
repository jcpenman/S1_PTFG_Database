ALTER TABLE ILA500.SHELL_LETTER
 DROP PRIMARY KEY CASCADE;

DROP TABLE ILA500.SHELL_LETTER CASCADE CONSTRAINTS;

CREATE TABLE ILA500.SHELL_LETTER
(
  DOC_ID           NUMBER(10)                   NOT NULL,
  DOC_NAME         VARCHAR2(15 BYTE)            NOT NULL,
  DOC_DESC         VARCHAR2(100 BYTE)           NOT NULL,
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
            INITIAL          512K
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

COMMENT ON TABLE ILA500.SHELL_LETTER IS 'Table holding details of each shell letter for ILA500';

COMMENT ON COLUMN ILA500.SHELL_LETTER.DOC_ID IS 'Primary key.';

COMMENT ON COLUMN ILA500.SHELL_LETTER.DOC_NAME IS 'File name of original document.';

COMMENT ON COLUMN ILA500.SHELL_LETTER.DOC_DESC IS 'Free text information on the file.';

COMMENT ON COLUMN ILA500.SHELL_LETTER.LAST_UPDATED_BY IS 'The date of the latest update or insert on the shell_LETTER table';

COMMENT ON COLUMN ILA500.SHELL_LETTER.LAST_UPDATED_ON IS 'The user to last update or insert a row on the shell_LETTER table';



CREATE UNIQUE INDEX ILA500.P_SHELL_LETTER ON ILA500.SHELL_LETTER
(DOC_ID)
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


CREATE OR REPLACE TRIGGER ILA500.SHELL_LTR_IUD
   AFTER DELETE OR INSERT OR UPDATE OF doc_id, doc_name, doc_desc, last_updated_by
   ON ILA500.SHELL_LETTER    FOR EACH ROW
DECLARE
   p_aud_date      DATE                                := SYSDATE;
   p_column_name   shell_letter_aud.column_name%TYPE   := NULL;
   p_primary_key   shell_letter_aud.primary_key%TYPE   := :OLD.doc_id;
   p_old           shell_letter_aud.OLD%TYPE           := NULL;
   p_new           shell_letter_aud.NEW%TYPE           := NULL;
   p_action        shell_letter_aud.action%TYPE        := NULL;
   p_username      shell_letter_aud.username%TYPE      := :NEW.last_updated_by;
BEGIN
   IF DELETING
   THEN
      p_action := 'D';
      p_username := :OLD.last_updated_by;
   ELSIF INSERTING
   THEN
      p_action := 'I';
      p_primary_key := :NEW.doc_id;
   ELSIF UPDATING
   THEN
      p_action := 'U';
   END IF;

   p_column_name := 'DOC_ID';
   p_old := :OLD.doc_id;
   p_new := :NEW.doc_id;
   pk_pop_aud.ins_shell_ltr_aud (p_aud_date,
                                 p_column_name,
                                 p_primary_key,
                                 p_old,
                                 p_new,
                                 p_action,
                                 p_username
                                );
   p_column_name := 'DOC_NAME';
   p_old := :OLD.doc_name;
   p_new := :NEW.doc_name;
   pk_pop_aud.ins_shell_ltr_aud (p_aud_date,
                                 p_column_name,
                                 p_primary_key,
                                 p_old,
                                 p_new,
                                 p_action,
                                 p_username
                                );
   p_column_name := 'DOC_DESC';
   p_old := :OLD.doc_desc;
   p_new := :NEW.doc_desc;
   pk_pop_aud.ins_shell_ltr_aud (p_aud_date,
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
   pk_pop_aud.ins_shell_ltr_aud (p_aud_date,
                                 p_column_name,
                                 p_primary_key,
                                 p_old,
                                 p_new,
                                 p_action,
                                 p_username
                                );
END shell_ltr_iud;
/


DROP PUBLIC SYNONYM SHELL_LETTER;

CREATE OR REPLACE PUBLIC SYNONYM SHELL_LETTER FOR ILA500.SHELL_LETTER;


ALTER TABLE ILA500.SHELL_LETTER ADD (
  CONSTRAINT P_SHELL_LETTER
  PRIMARY KEY
  (DOC_ID)
  USING INDEX ILA500.P_SHELL_LETTER
  ENABLE VALIDATE);

GRANT ALTER, DELETE, INSERT, SELECT, UPDATE, ON COMMIT REFRESH, QUERY REWRITE ON ILA500.SHELL_LETTER TO EDM_USER;

GRANT SELECT ON ILA500.SHELL_LETTER TO ILA500_SELECT;

GRANT INSERT, SELECT ON ILA500.SHELL_LETTER TO ILA500_SINSERT;

GRANT DELETE, INSERT, SELECT, UPDATE ON ILA500.SHELL_LETTER TO ILA500_SIUD;

GRANT ALTER, DELETE, INDEX, INSERT, REFERENCES, SELECT, UPDATE, ON COMMIT REFRESH, QUERY REWRITE, DEBUG, FLASHBACK ON ILA500.SHELL_LETTER TO U207511;
