ALTER TABLE ILA500.DOCUMENT_REGISTER
 DROP PRIMARY KEY CASCADE;

DROP TABLE ILA500.DOCUMENT_REGISTER CASCADE CONSTRAINTS;

CREATE TABLE ILA500.DOCUMENT_REGISTER
(
  DOC_REG_ID          NUMBER(10)                NOT NULL,
  SOURCE_TABLE        VARCHAR2(30 BYTE)         NOT NULL,
  PRIMARY_KEY         VARCHAR2(20 BYTE)         NOT NULL,
  DOCUMENT_TYPE_CODE  VARCHAR2(100 BYTE),
  RECEIVED_DATE       DATE CONSTRAINT NN_DR_RECEIVED_DATE NOT NULL,
  SESSION_YEAR        NUMBER(4) CONSTRAINT NN_DR_SESSION_YEAR NOT NULL,
  RETURNED_DATE       DATE,
  LAST_UPDATED_BY     VARCHAR2(15 BYTE)         DEFAULT USER CONSTRAINT NN_DR_LAST_UPDATED_BY NOT NULL,
  LAST_UPDATED_ON     DATE                      DEFAULT SYSDATE CONSTRAINT NN_DR_LAST_UPDATED_ON NOT NULL
)
TABLESPACE USERS
RESULT_CACHE (MODE DEFAULT)
PCTUSED    0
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
LOGGING 
NOCOMPRESS 
NOCACHE
NOPARALLEL
MONITORING;


CREATE UNIQUE INDEX ILA500.P_DOCUMENT_REGISTER ON ILA500.DOCUMENT_REGISTER
(DOC_REG_ID)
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


CREATE INDEX ILA500.S1_DR ON ILA500.DOCUMENT_REGISTER
(PRIMARY_KEY)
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


CREATE INDEX ILA500.S2_DR ON ILA500.DOCUMENT_REGISTER
(DOCUMENT_TYPE_CODE)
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


CREATE OR REPLACE TRIGGER ILA500.DOC_REG_IUD
   AFTER DELETE OR INSERT OR UPDATE OF doc_reg_id,
                                       source_table,
                                       primary_key,
                                       document_type_code,
                                       received_date,
                                       session_year,
                                       returned_date,
                                       last_updated_by
   ON ILA500.DOCUMENT_REGISTER    FOR EACH ROW
DECLARE
   p_aud_date      DATE                                     := SYSDATE;
   p_column_name   document_register_aud.column_name%TYPE   := NULL;
   p_primary_key   document_register_aud.primary_key%TYPE  := :OLD.doc_reg_id;
   p_old           document_register_aud.OLD%TYPE           := NULL;
   p_new           document_register_aud.NEW%TYPE           := NULL;
   p_action        document_register_aud.action%TYPE        := NULL;
   p_username      document_register_aud.username%TYPE      := :NEW.last_updated_by;
BEGIN
   IF DELETING
   THEN
      p_action := 'D';
      p_username := :OLD.last_updated_by;
   ELSIF INSERTING
   THEN
      p_action := 'I';
      p_primary_key := :NEW.doc_reg_id;
   ELSIF UPDATING
   THEN
      p_action := 'U';
   END IF;

   p_column_name := 'DOC_REG_ID';
   p_old := :OLD.doc_reg_id;
   p_new := :NEW.doc_reg_id;
   pk_pop_aud.ins_doc_reg_aud (p_aud_date,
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
   pk_pop_aud.ins_doc_reg_aud (p_aud_date,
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
   pk_pop_aud.ins_doc_reg_aud (p_aud_date,
                               p_column_name,
                               p_primary_key,
                               p_old,
                               p_new,
                               p_action,
                               p_username
                              );
   p_column_name := 'DOCUMENT_TYPE_CODE';
   p_old := :OLD.document_type_code;
   p_new := :NEW.document_type_code;
   pk_pop_aud.ins_doc_reg_aud (p_aud_date,
                               p_column_name,
                               p_primary_key,
                               p_old,
                               p_new,
                               p_action,
                               p_username
                              );
   p_column_name := 'RECEIVED_DATE';
   p_old := :OLD.received_date;
   p_new := :NEW.received_date;
   pk_pop_aud.ins_doc_reg_aud (p_aud_date,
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
   pk_pop_aud.ins_doc_reg_aud (p_aud_date,
                               p_column_name,
                               p_primary_key,
                               p_old,
                               p_new,
                               p_action,
                               p_username
                              );
   p_column_name := 'RETURNED_DATE';
   p_old := :OLD.returned_date;
   p_new := :NEW.returned_date;
   pk_pop_aud.ins_doc_reg_aud (p_aud_date,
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
   pk_pop_aud.ins_doc_reg_aud (p_aud_date,
                               p_column_name,
                               p_primary_key,
                               p_old,
                               p_new,
                               p_action,
                               p_username
                              );
END doc_reg_iud;
/


CREATE OR REPLACE TRIGGER ILA500.TRIG_DOCUMENT_REGISTER_SEQ BEFORE INSERT ON ILA500.DOCUMENT_REGISTER
FOR EACH ROW
BEGIN
SELECT doc_reg_id_seq.NEXTVAL into :new.doc_reg_id FROM dual;
END;
/


DROP PUBLIC SYNONYM DOCUMENT_REGISTER;

CREATE OR REPLACE PUBLIC SYNONYM DOCUMENT_REGISTER FOR ILA500.DOCUMENT_REGISTER;


ALTER TABLE ILA500.DOCUMENT_REGISTER ADD (
  CONSTRAINT P_DOCUMENT_REGISTER
  PRIMARY KEY
  (DOC_REG_ID)
  USING INDEX ILA500.P_DOCUMENT_REGISTER
  ENABLE VALIDATE);

GRANT ALTER, DELETE, INSERT, SELECT, UPDATE, ON COMMIT REFRESH, QUERY REWRITE ON ILA500.DOCUMENT_REGISTER TO EDM_USER;

GRANT SELECT ON ILA500.DOCUMENT_REGISTER TO ILA500_SELECT;

GRANT INSERT, SELECT ON ILA500.DOCUMENT_REGISTER TO ILA500_SINSERT;

GRANT DELETE, INSERT, SELECT, UPDATE ON ILA500.DOCUMENT_REGISTER TO ILA500_SIUD;

GRANT ALTER, DELETE, INDEX, INSERT, REFERENCES, SELECT, UPDATE, ON COMMIT REFRESH, QUERY REWRITE, DEBUG, FLASHBACK ON ILA500.DOCUMENT_REGISTER TO U207511;
