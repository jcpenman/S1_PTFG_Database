ALTER TABLE ILA500.COURSE_LEVEL
 DROP PRIMARY KEY CASCADE;

DROP TABLE ILA500.COURSE_LEVEL CASCADE CONSTRAINTS;

CREATE TABLE ILA500.COURSE_LEVEL
(
  COURSE_ID          NUMBER(10)                 NOT NULL,
  COURSE_LEVEL_DESC  VARCHAR2(80 BYTE)          NOT NULL,
  LAST_UPDATED_BY    VARCHAR2(15 BYTE)          DEFAULT USER                  NOT NULL,
  LAST_UPDATED_ON    DATE                       DEFAULT SYSDATE               NOT NULL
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

COMMENT ON TABLE ILA500.COURSE_LEVEL IS 'Table containing ILA500 Course Level Info. ';

COMMENT ON COLUMN ILA500.COURSE_LEVEL.COURSE_ID IS 'Unique identifier for each course level';

COMMENT ON COLUMN ILA500.COURSE_LEVEL.COURSE_LEVEL_DESC IS 'The level of the course eg HNC, HND, Degree etc';

COMMENT ON COLUMN ILA500.COURSE_LEVEL.LAST_UPDATED_BY IS 'The user to last update or insert a row on the course_level table';

COMMENT ON COLUMN ILA500.COURSE_LEVEL.LAST_UPDATED_ON IS 'The date of the latest update or insert on the course_level table';



CREATE UNIQUE INDEX ILA500.COURSE_LEVEL_PK ON ILA500.COURSE_LEVEL
(COURSE_ID)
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


CREATE OR REPLACE TRIGGER ILA500.COU_LEV_IUD
   AFTER DELETE OR INSERT OR UPDATE OF course_id, course_level_desc, last_updated_by
   ON ILA500.COURSE_LEVEL    FOR EACH ROW
DECLARE
   p_aud_date      DATE                                := SYSDATE;
   p_column_name   course_level_aud.column_name%TYPE   := NULL;
   p_primary_key   course_level_aud.primary_key%TYPE   := :OLD.course_id;
   p_old           course_level_aud.OLD%TYPE           := NULL;
   p_new           course_level_aud.NEW%TYPE           := NULL;
   p_action        course_level_aud.action%TYPE        := NULL;
   p_username      course_level_aud.username%TYPE      := :NEW.last_updated_by;
BEGIN
   IF DELETING
   THEN
      p_action := 'D';
      p_username := :OLD.last_updated_by;
   ELSIF INSERTING
   THEN
      p_action := 'I';
      p_primary_key := :NEW.course_id;
   ELSIF UPDATING
   THEN
      p_action := 'U';
   END IF;

   p_column_name := 'COURSE_ID';
   p_old := :OLD.course_id;
   p_new := :NEW.course_id;
   pk_pop_aud.ins_cou_lev_aud (p_aud_date,
                               p_column_name,
                               p_primary_key,
                               p_old,
                               p_new,
                               p_action,
                               p_username
                              );
   p_column_name := 'COURSE_LEVEL_DESC';
   p_old := :OLD.course_level_desc;
   p_new := :NEW.course_level_desc;
   pk_pop_aud.ins_cou_lev_aud (p_aud_date,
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
   pk_pop_aud.ins_cou_lev_aud (p_aud_date,
                               p_column_name,
                               p_primary_key,
                               p_old,
                               p_new,
                               p_action,
                               p_username
                              );
END cou_lev_iud;
/


CREATE OR REPLACE TRIGGER ILA500.TRIG_COURSE_LEVEL_SEQ BEFORE INSERT ON ILA500.COURSE_LEVEL
FOR EACH ROW
BEGIN
SELECT course_id_seq.NEXTVAL into :new.course_id FROM dual;
END;
/


DROP PUBLIC SYNONYM COURSE_LEVEL;

CREATE OR REPLACE PUBLIC SYNONYM COURSE_LEVEL FOR ILA500.COURSE_LEVEL;


ALTER TABLE ILA500.COURSE_LEVEL ADD (
  CONSTRAINT COURSE_LEVEL_PK
  PRIMARY KEY
  (COURSE_ID)
  USING INDEX ILA500.COURSE_LEVEL_PK
  ENABLE VALIDATE);

GRANT ALTER, DELETE, INSERT, SELECT, UPDATE, ON COMMIT REFRESH, QUERY REWRITE ON ILA500.COURSE_LEVEL TO EDM_USER;

GRANT SELECT ON ILA500.COURSE_LEVEL TO ILA500_SELECT;

GRANT INSERT, SELECT ON ILA500.COURSE_LEVEL TO ILA500_SINSERT;

GRANT DELETE, INSERT, SELECT, UPDATE ON ILA500.COURSE_LEVEL TO ILA500_SIUD;

GRANT ALTER, DELETE, INDEX, INSERT, REFERENCES, SELECT, UPDATE, ON COMMIT REFRESH, QUERY REWRITE, DEBUG, FLASHBACK ON ILA500.COURSE_LEVEL TO U207511;
