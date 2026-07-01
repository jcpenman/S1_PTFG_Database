ALTER TABLE ILA500.TRANSACTION_TYPE
 DROP PRIMARY KEY CASCADE;

DROP TABLE ILA500.TRANSACTION_TYPE CASCADE CONSTRAINTS;

CREATE TABLE ILA500.TRANSACTION_TYPE
(
  TRANSACTION_TYPE_ID  NUMBER(10)               NOT NULL,
  DESCRIPTION          VARCHAR2(20 BYTE)        NOT NULL,
  LAST_UPDATED_BY      VARCHAR2(15 BYTE)        DEFAULT USER                  NOT NULL,
  LAST_UPDATED_ON      DATE                     DEFAULT SYSDATE               NOT NULL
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

COMMENT ON TABLE ILA500.TRANSACTION_TYPE IS 'Table holding each type of payment transaction for an ILA500 payment';

COMMENT ON COLUMN ILA500.TRANSACTION_TYPE.TRANSACTION_TYPE_ID IS 'Unique identifier for each transaction type';

COMMENT ON COLUMN ILA500.TRANSACTION_TYPE.DESCRIPTION IS 'Description of each transaction type';

COMMENT ON COLUMN ILA500.TRANSACTION_TYPE.LAST_UPDATED_BY IS 'The user to last update or insert a row on the transaction_type table';

COMMENT ON COLUMN ILA500.TRANSACTION_TYPE.LAST_UPDATED_ON IS 'The date of the latest update or insert on the transaction_type table';



CREATE UNIQUE INDEX ILA500.TRANSACTION_TYPE_PK ON ILA500.TRANSACTION_TYPE
(TRANSACTION_TYPE_ID)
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


CREATE OR REPLACE TRIGGER ILA500.TRANS_TYPE_IUD
   AFTER DELETE OR INSERT OR UPDATE OF transaction_type_id, description, last_updated_by
   ON ILA500.TRANSACTION_TYPE    FOR EACH ROW
DECLARE
   p_aud_date      DATE                                    := SYSDATE;
   p_column_name   transaction_type_aud.column_name%TYPE   := NULL;
   p_primary_key   transaction_type_aud.primary_key%TYPE
                                                  := :OLD.transaction_type_id;
   p_old           transaction_type_aud.OLD%TYPE           := NULL;
   p_new           transaction_type_aud.NEW%TYPE           := NULL;
   p_action        transaction_type_aud.action%TYPE        := NULL;
   p_username      transaction_type_aud.username%TYPE      := :NEW.LAST_UPDATED_BY;
BEGIN
   IF DELETING
   THEN
      p_action := 'D';
      p_username := :OLD.LAST_UPDATED_BY;
   ELSIF INSERTING
   THEN
      p_action := 'I';
      p_primary_key := :NEW.transaction_type_id;
   ELSIF UPDATING
   THEN
      p_action := 'U';
   END IF;

   p_column_name := 'TRANSACTION_TYPE_ID';
   p_old := :OLD.transaction_type_id;
   p_new := :NEW.transaction_type_id;
   pk_pop_aud.ins_trans_type_aud (p_aud_date,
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
   pk_pop_aud.ins_trans_type_aud (p_aud_date,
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
   pk_pop_aud.ins_trans_type_aud (p_aud_date,
                                  p_column_name,
                                  p_primary_key,
                                  p_old,
                                  p_new,
                                  p_action,
                                  p_username
                                 );
END trans_type_iud;
/


DROP PUBLIC SYNONYM TRANSACTION_TYPE;

CREATE OR REPLACE PUBLIC SYNONYM TRANSACTION_TYPE FOR ILA500.TRANSACTION_TYPE;


ALTER TABLE ILA500.TRANSACTION_TYPE ADD (
  CONSTRAINT TRANSACTION_TYPE_PK
  PRIMARY KEY
  (TRANSACTION_TYPE_ID)
  USING INDEX ILA500.TRANSACTION_TYPE_PK
  ENABLE VALIDATE);

GRANT ALTER, DELETE, INSERT, SELECT, UPDATE, ON COMMIT REFRESH, QUERY REWRITE ON ILA500.TRANSACTION_TYPE TO EDM_USER;

GRANT SELECT ON ILA500.TRANSACTION_TYPE TO ILA500_SELECT;

GRANT INSERT, SELECT ON ILA500.TRANSACTION_TYPE TO ILA500_SINSERT;

GRANT DELETE, INSERT, SELECT, UPDATE ON ILA500.TRANSACTION_TYPE TO ILA500_SIUD;

GRANT ALTER, DELETE, INDEX, INSERT, REFERENCES, SELECT, UPDATE, ON COMMIT REFRESH, QUERY REWRITE, DEBUG, FLASHBACK ON ILA500.TRANSACTION_TYPE TO U207511;
