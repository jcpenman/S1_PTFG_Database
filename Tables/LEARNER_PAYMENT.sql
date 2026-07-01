ALTER TABLE ILA500.LEARNER_PAYMENT
 DROP PRIMARY KEY CASCADE;

DROP TABLE ILA500.LEARNER_PAYMENT CASCADE CONSTRAINTS;

CREATE TABLE ILA500.LEARNER_PAYMENT
(
  LEARNER_PAYMENT_ID      NUMBER                NOT NULL,
  LEARNER_APPLICATION_ID  NUMBER                NOT NULL,
  PROVIDER_PAYMENT_ID     NUMBER,
  TRANSACTION_TYPE_ID     NUMBER                NOT NULL,
  PAYMENT_STATUS_ID       NUMBER                NOT NULL,
  AMOUNT                  NUMBER(15,2)          DEFAULT 0,
  LAST_UPDATED_BY         VARCHAR2(25 BYTE)     DEFAULT USER                  NOT NULL,
  LAST_UPDATED_ON         DATE                  DEFAULT SYSDATE               NOT NULL
)
TABLESPACE USERS
RESULT_CACHE (MODE DEFAULT)
PCTUSED    0
PCTFREE    10
INITRANS   1
MAXTRANS   255
STORAGE    (
            INITIAL          640K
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


CREATE UNIQUE INDEX ILA500.LEARNER_PAYMENT_PK ON ILA500.LEARNER_PAYMENT
(LEARNER_PAYMENT_ID)
LOGGING
TABLESPACE USERS
PCTFREE    10
INITRANS   2
MAXTRANS   255
STORAGE    (
            INITIAL          320K
            NEXT             1M
            MINEXTENTS       1
            MAXEXTENTS       UNLIMITED
            PCTINCREASE      0
            BUFFER_POOL      DEFAULT
            FLASH_CACHE      DEFAULT
            CELL_FLASH_CACHE DEFAULT
           )
NOPARALLEL;


CREATE OR REPLACE TRIGGER ILA500.LEA_PAY_IUD
   AFTER DELETE OR INSERT OR UPDATE OF learner_payment_id,
                                       learner_application_id,
                                       provider_payment_id,
                                       transaction_type_id,
                                       payment_status_id,
                                       amount,
                                       last_updated_by
   ON ILA500.LEARNER_PAYMENT    FOR EACH ROW
DECLARE
   p_aud_date      DATE                                   := SYSDATE;
   p_column_name   learner_payment_aud.column_name%TYPE   := NULL;
   p_primary_key   learner_payment_aud.primary_key%TYPE
                                                   := :OLD.learner_payment_id;
   p_old           learner_payment_aud.OLD%TYPE           := NULL;
   p_new           learner_payment_aud.NEW%TYPE           := NULL;
   p_action        learner_payment_aud.action%TYPE        := NULL;
   p_username      learner_payment_aud.username%TYPE      := :NEW.last_updated_by;
BEGIN
   IF DELETING
   THEN
      p_action := 'D';
      p_username := :OLD.last_updated_by;
   ELSIF INSERTING
   THEN
      p_action := 'I';
      p_primary_key := :NEW.learner_payment_id;
   ELSIF UPDATING
   THEN
      p_action := 'U';
   END IF;

   p_column_name := 'LEARNER_PAYMENT_ID';
   p_old := :OLD.learner_payment_id;
   p_new := :NEW.learner_payment_id;
   pk_pop_aud.ins_lea_pay_aud (p_aud_date,
                               p_column_name,
                               p_primary_key,
                               p_old,
                               p_new,
                               p_action,
                               p_username
                              );
   p_column_name := 'LEARNER_APPLICATION_ID';
   p_old := :OLD.learner_application_id;
   p_new := :NEW.learner_application_id;
   pk_pop_aud.ins_lea_pay_aud (p_aud_date,
                               p_column_name,
                               p_primary_key,
                               p_old,
                               p_new,
                               p_action,
                               p_username
                              );
   p_column_name := 'PROVIDER_PAYMENT_ID';
   p_old := :OLD.provider_payment_id;
   p_new := :NEW.provider_payment_id;
   pk_pop_aud.ins_lea_pay_aud (p_aud_date,
                               p_column_name,
                               p_primary_key,
                               p_old,
                               p_new,
                               p_action,
                               p_username
                              );
   p_column_name := 'TRANSACTION_TYPE_ID';
   p_old := :OLD.transaction_type_id;
   p_new := :NEW.transaction_type_id;
   pk_pop_aud.ins_lea_pay_aud (p_aud_date,
                               p_column_name,
                               p_primary_key,
                               p_old,
                               p_new,
                               p_action,
                               p_username
                              );
   p_column_name := 'PAYMENT_STATUS_ID';
   p_old := :OLD.payment_status_id;
   p_new := :NEW.payment_status_id;
   pk_pop_aud.ins_lea_pay_aud (p_aud_date,
                               p_column_name,
                               p_primary_key,
                               p_old,
                               p_new,
                               p_action,
                               p_username
                              );
   p_column_name := 'AMOUNT';
   p_old := :OLD.amount;
   p_new := :NEW.amount;
   pk_pop_aud.ins_lea_pay_aud (p_aud_date,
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
   pk_pop_aud.ins_lea_pay_aud (p_aud_date,
                               p_column_name,
                               p_primary_key,
                               p_old,
                               p_new,
                               p_action,
                               p_username
                              );
END lea_pay_iud;
/


CREATE OR REPLACE TRIGGER ILA500.TRIG_LEARNER_PAYMENT_SEQ BEFORE INSERT ON ILA500.LEARNER_PAYMENT
FOR EACH ROW
BEGIN
SELECT learner_payment_id_seq.NEXTVAL into :new.learner_payment_id FROM dual;
END;
/


DROP PUBLIC SYNONYM LEARNER_PAYMENT;

CREATE OR REPLACE PUBLIC SYNONYM LEARNER_PAYMENT FOR ILA500.LEARNER_PAYMENT;


ALTER TABLE ILA500.LEARNER_PAYMENT ADD (
  CONSTRAINT LEARNER_PAYMENT_PK
  PRIMARY KEY
  (LEARNER_PAYMENT_ID)
  USING INDEX ILA500.LEARNER_PAYMENT_PK
  ENABLE VALIDATE);

GRANT ALTER, DELETE, INSERT, SELECT, UPDATE, ON COMMIT REFRESH, QUERY REWRITE ON ILA500.LEARNER_PAYMENT TO EDM_USER;

GRANT SELECT ON ILA500.LEARNER_PAYMENT TO ILA500_SELECT;

GRANT INSERT, SELECT ON ILA500.LEARNER_PAYMENT TO ILA500_SINSERT;

GRANT DELETE, INSERT, SELECT, UPDATE ON ILA500.LEARNER_PAYMENT TO ILA500_SIUD;

GRANT ALTER, DELETE, INDEX, INSERT, REFERENCES, SELECT, UPDATE, ON COMMIT REFRESH, QUERY REWRITE, DEBUG, FLASHBACK ON ILA500.LEARNER_PAYMENT TO U207511;
