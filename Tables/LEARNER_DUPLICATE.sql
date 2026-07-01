ALTER TABLE ILA500.LEARNER_DUPLICATE
 DROP PRIMARY KEY CASCADE;

DROP TABLE ILA500.LEARNER_DUPLICATE CASCADE CONSTRAINTS;

CREATE TABLE ILA500.LEARNER_DUPLICATE
(
  LEARNER_DUPLICATE_ID  NUMBER                  NOT NULL,
  LEARNER_ID            VARCHAR2(10 BYTE),
  DUPLICATE_SYSTEM      VARCHAR2(10 BYTE),
  DUPLICATE_ID          VARCHAR2(10 BYTE),
  DSA_DUPLICATE         VARCHAR2(1 BYTE),
  LAST_UPDATED_BY       VARCHAR2(15 BYTE)       DEFAULT USER                  NOT NULL,
  LAST_UPDATED_ON       DATE                    DEFAULT SYSDATE               NOT NULL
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

COMMENT ON COLUMN ILA500.LEARNER_DUPLICATE.LEARNER_DUPLICATE_ID IS 'Unique learner_duplicate reference number';

COMMENT ON COLUMN ILA500.LEARNER_DUPLICATE.LEARNER_ID IS 'Correct ILA reference number for this learner - FK to learner table';

COMMENT ON COLUMN ILA500.LEARNER_DUPLICATE.DUPLICATE_ID IS 'Incorrect ILA reference number for this learner';



CREATE UNIQUE INDEX ILA500.LEARNER_DUPLICATE_PK ON ILA500.LEARNER_DUPLICATE
(LEARNER_DUPLICATE_ID)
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


CREATE OR REPLACE TRIGGER ILA500.LEA_DUP_IUD
   AFTER DELETE OR INSERT OR UPDATE OF learner_duplicate_id,
                                       learner_id,
                                       duplicate_system,
                                       duplicate_id,
                                       dsa_duplicate,
                                       last_updated_by
   ON ILA500.LEARNER_DUPLICATE    FOR EACH ROW
DECLARE
   p_aud_date      DATE                                     := SYSDATE;
   p_column_name   learner_duplicate_aud.column_name%TYPE   := NULL;
   p_primary_key   learner_duplicate_aud.primary_key%TYPE
                                                 := :OLD.learner_duplicate_id;
   p_old           learner_duplicate_aud.OLD%TYPE           := NULL;
   p_new           learner_duplicate_aud.NEW%TYPE           := NULL;
   p_action        learner_duplicate_aud.action%TYPE        := NULL;
   p_username      learner_duplicate_aud.username%TYPE      := :NEW.last_updated_by;
BEGIN
   IF DELETING
   THEN
      p_action := 'D';
      p_username := :OLD.last_updated_by;
   ELSIF INSERTING
   THEN
      p_action := 'I';
      p_primary_key := :NEW.learner_duplicate_id;
   ELSIF UPDATING
   THEN
      p_action := 'U';
   END IF;

   p_column_name := 'LEARNER_DUPLICATE_ID';
   p_old := :OLD.learner_duplicate_id;
   p_new := :NEW.learner_duplicate_id;
   pk_pop_aud.ins_lea_dup_aud (p_aud_date,
                               p_column_name,
                               p_primary_key,
                               p_old,
                               p_new,
                               p_action,
                               p_username
                              );
   p_column_name := 'LEARNER_ID';
   p_old := :OLD.learner_id;
   p_new := :NEW.learner_id;
   pk_pop_aud.ins_lea_dup_aud (p_aud_date,
                               p_column_name,
                               p_primary_key,
                               p_old,
                               p_new,
                               p_action,
                               p_username
                              );
   p_column_name := 'DUPLICATE_SYSTEM';
   p_old := :OLD.duplicate_system;
   p_new := :NEW.duplicate_system;
   pk_pop_aud.ins_lea_dup_aud (p_aud_date,
                               p_column_name,
                               p_primary_key,
                               p_old,
                               p_new,
                               p_action,
                               p_username
                              );
   p_column_name := 'DUPLICATE_ID';
   p_old := :OLD.duplicate_id;
   p_new := :NEW.duplicate_id;
   pk_pop_aud.ins_lea_dup_aud (p_aud_date,
                               p_column_name,
                               p_primary_key,
                               p_old,
                               p_new,
                               p_action,
                               p_username
                              );
   p_column_name := 'DSA_DUPLICATE';
   p_old := :OLD.dsa_duplicate;
   p_new := :NEW.dsa_duplicate;
   pk_pop_aud.ins_lea_dup_aud (p_aud_date,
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
   pk_pop_aud.ins_lea_dup_aud (p_aud_date,
                               p_column_name,
                               p_primary_key,
                               p_old,
                               p_new,
                               p_action,
                               p_username
                              );
END lea_dup_iud;
/


CREATE OR REPLACE TRIGGER ILA500.TRIG_LEARNER_DUPLICATE_SEQ BEFORE INSERT ON ILA500.LEARNER_DUPLICATE
FOR EACH ROW
BEGIN
SELECT learner_duplicate_id_seq.NEXTVAL into :new.learner_duplicate_id FROM dual;
END;
/


DROP PUBLIC SYNONYM LEARNER_DUPLICATE;

CREATE OR REPLACE PUBLIC SYNONYM LEARNER_DUPLICATE FOR ILA500.LEARNER_DUPLICATE;


ALTER TABLE ILA500.LEARNER_DUPLICATE ADD (
  CONSTRAINT LEARNER_DUPLICATE_PK
  PRIMARY KEY
  (LEARNER_DUPLICATE_ID)
  USING INDEX ILA500.LEARNER_DUPLICATE_PK
  ENABLE VALIDATE);

GRANT ALTER, DELETE, INSERT, SELECT, UPDATE, ON COMMIT REFRESH, QUERY REWRITE ON ILA500.LEARNER_DUPLICATE TO EDM_USER;

GRANT SELECT ON ILA500.LEARNER_DUPLICATE TO ILA500_SELECT;

GRANT INSERT, SELECT ON ILA500.LEARNER_DUPLICATE TO ILA500_SINSERT;

GRANT DELETE, INSERT, SELECT, UPDATE ON ILA500.LEARNER_DUPLICATE TO ILA500_SIUD;

GRANT ALTER, DELETE, INDEX, INSERT, REFERENCES, SELECT, UPDATE, ON COMMIT REFRESH, QUERY REWRITE, DEBUG, FLASHBACK ON ILA500.LEARNER_DUPLICATE TO U207511;
