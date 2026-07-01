ALTER TABLE ILA500.ILA500_CONFIG_DATA
 DROP PRIMARY KEY CASCADE;

DROP TABLE ILA500.ILA500_CONFIG_DATA CASCADE CONSTRAINTS;

CREATE TABLE ILA500.ILA500_CONFIG_DATA
(
  ITEM_NAME        VARCHAR2(40 BYTE) CONSTRAINT NN_ICD_ITEM_NAME NOT NULL,
  CVAL             VARCHAR2(4000 BYTE),
  NVAL             NUMBER,
  LAST_UPDATED_BY  VARCHAR2(15 BYTE)            DEFAULT USER                  NOT NULL,
  LAST_UPDATED_ON  DATE                         DEFAULT SYSDATE               NOT NULL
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


CREATE UNIQUE INDEX ILA500.P_ICD ON ILA500.ILA500_CONFIG_DATA
(ITEM_NAME)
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


CREATE OR REPLACE TRIGGER ILA500.CONFIG_DATA_IUD
   AFTER DELETE OR INSERT OR UPDATE OF item_name, cval, nval, last_updated_by
   ON ILA500.ILA500_CONFIG_DATA    FOR EACH ROW
DECLARE
   p_aud_date      DATE                                      := SYSDATE;
   p_column_name   ila500_config_data_aud.column_name%TYPE   := NULL;
   p_primary_key   ila500_config_data_aud.primary_key%TYPE  := :OLD.item_name;
   p_old           ila500_config_data_aud.OLD%TYPE           := NULL;
   p_new           ila500_config_data_aud.NEW%TYPE           := NULL;
   p_action        ila500_config_data_aud.action%TYPE        := NULL;
   p_username      ila500_config_data_aud.username%TYPE      := :NEW.last_updated_by;
BEGIN
   IF DELETING
   THEN
      p_action := 'D';
      p_username := :OLD.last_updated_by;
   ELSIF INSERTING
   THEN
      p_action := 'I';
      p_primary_key := :NEW.item_name;
   ELSIF UPDATING
   THEN
      p_action := 'U';
   END IF;

   p_column_name := 'ITEM_NAME';
   p_old := :OLD.item_name;
   p_new := :NEW.item_name;
   pk_pop_aud.ins_config_data_aud (p_aud_date,
                                   p_column_name,
                                   p_primary_key,
                                   p_old,
                                   p_new,
                                   p_action,
                                   p_username
                                  );
   p_column_name := 'CVAL';
   p_old := :OLD.cval;
   p_new := :NEW.cval;
   pk_pop_aud.ins_config_data_aud (p_aud_date,
                                   p_column_name,
                                   p_primary_key,
                                   p_old,
                                   p_new,
                                   p_action,
                                   p_username
                                  );
   p_column_name := 'NVAL';
   p_old := :OLD.nval;
   p_new := :NEW.nval;
   pk_pop_aud.ins_config_data_aud (p_aud_date,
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
   pk_pop_aud.ins_config_data_aud (p_aud_date,
                                   p_column_name,
                                   p_primary_key,
                                   p_old,
                                   p_new,
                                   p_action,
                                   p_username
                                  );
END config_data_iud;
/


DROP PUBLIC SYNONYM ILA500_CONFIG_DATA;

CREATE OR REPLACE PUBLIC SYNONYM ILA500_CONFIG_DATA FOR ILA500.ILA500_CONFIG_DATA;


ALTER TABLE ILA500.ILA500_CONFIG_DATA ADD (
  CONSTRAINT P_ICD
  PRIMARY KEY
  (ITEM_NAME)
  USING INDEX ILA500.P_ICD
  ENABLE VALIDATE);

GRANT ALTER, DELETE, INSERT, SELECT, UPDATE, ON COMMIT REFRESH, QUERY REWRITE ON ILA500.ILA500_CONFIG_DATA TO EDM_USER;

GRANT SELECT ON ILA500.ILA500_CONFIG_DATA TO ILA500_SELECT;

GRANT INSERT, SELECT ON ILA500.ILA500_CONFIG_DATA TO ILA500_SINSERT;

GRANT DELETE, INSERT, SELECT, UPDATE ON ILA500.ILA500_CONFIG_DATA TO ILA500_SIUD;

GRANT ALTER, DELETE, INDEX, INSERT, REFERENCES, SELECT, UPDATE, ON COMMIT REFRESH, QUERY REWRITE, DEBUG, FLASHBACK ON ILA500.ILA500_CONFIG_DATA TO U207511;
