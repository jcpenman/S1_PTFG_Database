ALTER TABLE ILA500.PROVIDER_TYPE
 DROP PRIMARY KEY CASCADE;

DROP TABLE ILA500.PROVIDER_TYPE CASCADE CONSTRAINTS;

CREATE TABLE ILA500.PROVIDER_TYPE
(
  PROV_TYPE_ID     NUMBER(10)                   NOT NULL,
  PROV_TYPE_DESC   VARCHAR2(25 BYTE)            NOT NULL,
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

COMMENT ON TABLE ILA500.PROVIDER_TYPE IS 'Table holding each learning provider type for ILA500';

COMMENT ON COLUMN ILA500.PROVIDER_TYPE.PROV_TYPE_ID IS 'Unique identifier for each provider type';

COMMENT ON COLUMN ILA500.PROVIDER_TYPE.PROV_TYPE_DESC IS 'Description of each provider type';

COMMENT ON COLUMN ILA500.PROVIDER_TYPE.LAST_UPDATED_BY IS 'The user to last update or insert a row on the provider_type table';

COMMENT ON COLUMN ILA500.PROVIDER_TYPE.LAST_UPDATED_ON IS 'The date of the latest update or insert on the provider_type table';



CREATE UNIQUE INDEX ILA500.PROVIDER_TYPE_PK ON ILA500.PROVIDER_TYPE
(PROV_TYPE_ID)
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


CREATE OR REPLACE TRIGGER ILA500.PROV_TYPE_IUD
   AFTER DELETE OR INSERT OR UPDATE OF prov_type_id, prov_type_desc, last_updated_by
   ON ILA500.PROVIDER_TYPE    FOR EACH ROW
DECLARE
   p_aud_date      DATE                                 := SYSDATE;
   p_column_name   provider_type_aud.column_name%TYPE   := NULL;
   p_primary_key   provider_type_aud.primary_key%TYPE   := :OLD.prov_type_id;
   p_old           provider_type_aud.OLD%TYPE           := NULL;
   p_new           provider_type_aud.NEW%TYPE           := NULL;
   p_action        provider_type_aud.action%TYPE        := NULL;
   p_username      provider_type_aud.username%TYPE      := :NEW.last_updated_by;
BEGIN
   IF DELETING
   THEN
      p_action := 'D';
      p_username := :OLD.last_updated_by;
   ELSIF INSERTING
   THEN
      p_action := 'I';
      p_primary_key := :NEW.prov_type_id;
   ELSIF UPDATING
   THEN
      p_action := 'U';
   END IF;

   p_column_name := 'PROV_TYPE_ID';
   p_old := :OLD.prov_type_id;
   p_new := :NEW.prov_type_id;
   pk_pop_aud.ins_prov_type_aud (p_aud_date,
                                 p_column_name,
                                 p_primary_key,
                                 p_old,
                                 p_new,
                                 p_action,
                                 p_username
                                );
   p_column_name := 'PROV_TYPE_DESC';
   p_old := :OLD.prov_type_desc;
   p_new := :NEW.prov_type_desc;
   pk_pop_aud.ins_prov_type_aud (p_aud_date,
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
   pk_pop_aud.ins_prov_type_aud (p_aud_date,
                                 p_column_name,
                                 p_primary_key,
                                 p_old,
                                 p_new,
                                 p_action,
                                 p_username
                                );
END prov_type_iud;
/


DROP PUBLIC SYNONYM PROVIDER_TYPE;

CREATE OR REPLACE PUBLIC SYNONYM PROVIDER_TYPE FOR ILA500.PROVIDER_TYPE;


ALTER TABLE ILA500.PROVIDER_TYPE ADD (
  CONSTRAINT PROVIDER_TYPE_PK
  PRIMARY KEY
  (PROV_TYPE_ID)
  USING INDEX ILA500.PROVIDER_TYPE_PK
  ENABLE VALIDATE);

GRANT ALTER, DELETE, INSERT, SELECT, UPDATE, ON COMMIT REFRESH, QUERY REWRITE ON ILA500.PROVIDER_TYPE TO EDM_USER;

GRANT SELECT ON ILA500.PROVIDER_TYPE TO ILA500_SELECT;

GRANT INSERT, SELECT ON ILA500.PROVIDER_TYPE TO ILA500_SINSERT;

GRANT DELETE, INSERT, SELECT, UPDATE ON ILA500.PROVIDER_TYPE TO ILA500_SIUD;

GRANT ALTER, DELETE, INDEX, INSERT, REFERENCES, SELECT, UPDATE, ON COMMIT REFRESH, QUERY REWRITE, DEBUG, FLASHBACK ON ILA500.PROVIDER_TYPE TO U207511;
