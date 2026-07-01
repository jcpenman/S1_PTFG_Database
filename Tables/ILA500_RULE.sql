ALTER TABLE ILA500.ILA500_RULE
 DROP PRIMARY KEY CASCADE;

DROP TABLE ILA500.ILA500_RULE CASCADE CONSTRAINTS;

CREATE TABLE ILA500.ILA500_RULE
(
  RULE_ID          NUMBER(10)                   NOT NULL,
  RULE_TYPE        VARCHAR2(15 BYTE)            NOT NULL,
  RULE_VALUE       VARCHAR2(100 BYTE)           NOT NULL,
  RULE_STATUS      VARCHAR2(12 BYTE)            NOT NULL,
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

COMMENT ON TABLE ILA500.ILA500_RULE IS 'Table containing the RULE of eligibility for an ILA500 application.';

COMMENT ON COLUMN ILA500.ILA500_RULE.RULE_ID IS 'Unique identifier for each ILA500 application rule';

COMMENT ON COLUMN ILA500.ILA500_RULE.RULE_TYPE IS 'The type of rule';

COMMENT ON COLUMN ILA500.ILA500_RULE.RULE_VALUE IS 'The current value of the rule';

COMMENT ON COLUMN ILA500.ILA500_RULE.RULE_STATUS IS 'The current status of the rule, eg applicable, non applicable';

COMMENT ON COLUMN ILA500.ILA500_RULE.LAST_UPDATED_BY IS 'The user to last update or insert a row on the ILA500_RULE table';

COMMENT ON COLUMN ILA500.ILA500_RULE.LAST_UPDATED_ON IS 'The date of the latest update or insert on the ILA500 table';



CREATE UNIQUE INDEX ILA500.ILA500_RULE_PK ON ILA500.ILA500_RULE
(RULE_ID)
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


CREATE OR REPLACE TRIGGER ILA500.RULE_IUD
   AFTER DELETE OR INSERT OR UPDATE OF rule_id,
                                       rule_type,
                                       rule_value,
                                       rule_status,
                                       last_updated_by
   ON ILA500.ILA500_RULE    FOR EACH ROW
DECLARE
   p_aud_date      DATE                               := SYSDATE;
   p_column_name   ila500_rule_aud.column_name%TYPE   := NULL;
   p_primary_key   ila500_rule_aud.primary_key%TYPE   := :OLD.rule_id;
   p_old           ila500_rule_aud.OLD%TYPE           := NULL;
   p_new           ila500_rule_aud.NEW%TYPE           := NULL;
   p_action        ila500_rule_aud.action%TYPE        := NULL;
   p_username      ila500_rule_aud.username%TYPE      := :NEW.last_updated_by;
BEGIN
   IF DELETING
   THEN
      p_action := 'D';
      p_username := :OLD.last_updated_by;
   ELSIF INSERTING
   THEN
      p_action := 'I';
      p_primary_key := :NEW.rule_id;
   ELSIF UPDATING
   THEN
      p_action := 'U';
   END IF;

   p_column_name := 'RULE_ID';
   p_old := :OLD.rule_id;
   p_new := :NEW.rule_id;
   pk_pop_aud.ins_rule_aud (p_aud_date,
                            p_column_name,
                            p_primary_key,
                            p_old,
                            p_new,
                            p_action,
                            p_username
                           );
   p_column_name := 'RULE_TYPE';
   p_old := :OLD.rule_type;
   p_new := :NEW.rule_type;
   pk_pop_aud.ins_rule_aud (p_aud_date,
                            p_column_name,
                            p_primary_key,
                            p_old,
                            p_new,
                            p_action,
                            p_username
                           );
   p_column_name := 'RULE_VALUE';
   p_old := :OLD.rule_value;
   p_new := :NEW.rule_value;
   pk_pop_aud.ins_rule_aud (p_aud_date,
                            p_column_name,
                            p_primary_key,
                            p_old,
                            p_new,
                            p_action,
                            p_username
                           );
   p_column_name := 'RULE_STATUS';
   p_old := :OLD.rule_status;
   p_new := :NEW.rule_status;
   pk_pop_aud.ins_rule_aud (p_aud_date,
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
   pk_pop_aud.ins_rule_aud (p_aud_date,
                            p_column_name,
                            p_primary_key,
                            p_old,
                            p_new,
                            p_action,
                            p_username
                           );
END rule_iud;
/


DROP PUBLIC SYNONYM ILA500_RULE;

CREATE OR REPLACE PUBLIC SYNONYM ILA500_RULE FOR ILA500.ILA500_RULE;


ALTER TABLE ILA500.ILA500_RULE ADD (
  CONSTRAINT ILA500_RULE_PK
  PRIMARY KEY
  (RULE_ID)
  USING INDEX ILA500.ILA500_RULE_PK
  ENABLE VALIDATE);

GRANT ALTER, DELETE, INSERT, SELECT, UPDATE, ON COMMIT REFRESH, QUERY REWRITE ON ILA500.ILA500_RULE TO EDM_USER;

GRANT SELECT ON ILA500.ILA500_RULE TO ILA500_SELECT;

GRANT INSERT, SELECT ON ILA500.ILA500_RULE TO ILA500_SINSERT;

GRANT DELETE, INSERT, SELECT, UPDATE ON ILA500.ILA500_RULE TO ILA500_SIUD;

GRANT ALTER, DELETE, INDEX, INSERT, REFERENCES, SELECT, UPDATE, ON COMMIT REFRESH, QUERY REWRITE, DEBUG, FLASHBACK ON ILA500.ILA500_RULE TO U207511;
