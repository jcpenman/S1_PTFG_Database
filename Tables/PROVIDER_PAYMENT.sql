ALTER TABLE ILA500.PROVIDER_PAYMENT
 DROP PRIMARY KEY CASCADE;

DROP TABLE ILA500.PROVIDER_PAYMENT CASCADE CONSTRAINTS;

CREATE TABLE ILA500.PROVIDER_PAYMENT
(
  PROVIDER_PAYMENT_ID  NUMBER                   NOT NULL,
  PROVIDER_ID          NUMBER                   NOT NULL,
  BACS_RUN_ID          NUMBER                   NOT NULL,
  ADI_PAYMENT_ID       NUMBER,
  PAYMENT_STATUS_ID    NUMBER                   DEFAULT 1                     NOT NULL,
  TOTAL_AMOUNT         NUMBER(15,2)             DEFAULT 0                     NOT NULL,
  DEBITS_AMOUNT        NUMBER(15,2)             DEFAULT 0                     NOT NULL,
  CREDITS_AMOUNT       NUMBER(15,2)             DEFAULT 0                     NOT NULL,
  PROV_BAL_AMOUNT      NUMBER(15,2)             DEFAULT 0                     NOT NULL,
  LAST_UPDATED_BY      VARCHAR2(25 BYTE)        DEFAULT USER                  NOT NULL,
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


CREATE UNIQUE INDEX ILA500.PROVIDER_PAYMENT_PK ON ILA500.PROVIDER_PAYMENT
(PROVIDER_PAYMENT_ID)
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


CREATE OR REPLACE TRIGGER ILA500.PROV_PAY_IUD
   AFTER DELETE OR INSERT OR UPDATE OF provider_payment_id,
                                       provider_id,
                                       bacs_run_id,
                                       adi_payment_id,
                                       payment_status_id,
                                       total_amount,
                                       debits_amount,
                                       credits_amount,
                                       prov_bal_amount,
                                       last_updated_by
   ON ILA500.PROVIDER_PAYMENT    FOR EACH ROW
DECLARE
   p_aud_date      DATE                                    := SYSDATE;
   p_column_name   provider_payment_aud.column_name%TYPE   := NULL;
   p_primary_key   provider_payment_aud.primary_key%TYPE
                                                  := :OLD.provider_payment_id;
   p_old           provider_payment_aud.OLD%TYPE           := NULL;
   p_new           provider_payment_aud.NEW%TYPE           := NULL;
   p_action        provider_payment_aud.action%TYPE        := NULL;
   p_username      provider_payment_aud.username%TYPE      := :NEW.last_updated_by;
BEGIN
   IF DELETING
   THEN
      p_action := 'D';
      p_username := :OLD.last_updated_by;
   ELSIF INSERTING
   THEN
      p_action := 'I';
      p_primary_key := :NEW.provider_payment_id;
   ELSIF UPDATING
   THEN
      p_action := 'U';
   END IF;

   p_column_name := 'PROVIDER_PAYMENT_ID';
   p_old := :OLD.provider_payment_id;
   p_new := :NEW.provider_payment_id;
   pk_pop_aud.ins_prov_pay_aud (p_aud_date,
                                p_column_name,
                                p_primary_key,
                                p_old,
                                p_new,
                                p_action,
                                p_username
                               );
   p_column_name := 'PROVIDER_ID';
   p_old := :OLD.provider_id;
   p_new := :NEW.provider_id;
   pk_pop_aud.ins_prov_pay_aud (p_aud_date,
                                p_column_name,
                                p_primary_key,
                                p_old,
                                p_new,
                                p_action,
                                p_username
                               );
   p_column_name := 'BACS_RUN_ID';
   p_old := :OLD.bacs_run_id;
   p_new := :NEW.bacs_run_id;
   pk_pop_aud.ins_prov_pay_aud (p_aud_date,
                                p_column_name,
                                p_primary_key,
                                p_old,
                                p_new,
                                p_action,
                                p_username
                               );
   p_column_name := 'ADI_PAYMENT_ID';
   p_old := :OLD.adi_payment_id;
   p_new := :NEW.adi_payment_id;
   pk_pop_aud.ins_prov_pay_aud (p_aud_date,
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
   pk_pop_aud.ins_prov_pay_aud (p_aud_date,
                                p_column_name,
                                p_primary_key,
                                p_old,
                                p_new,
                                p_action,
                                p_username
                               );
   p_column_name := 'TOTAL_AMOUNT';
   p_old := :OLD.total_amount;
   p_new := :NEW.total_amount;
   pk_pop_aud.ins_prov_pay_aud (p_aud_date,
                                p_column_name,
                                p_primary_key,
                                p_old,
                                p_new,
                                p_action,
                                p_username
                               );
   p_column_name := 'DEBITS_AMOUNT';
   p_old := :OLD.debits_amount;
   p_new := :NEW.debits_amount;
   pk_pop_aud.ins_prov_pay_aud (p_aud_date,
                                p_column_name,
                                p_primary_key,
                                p_old,
                                p_new,
                                p_action,
                                p_username
                               );
   p_column_name := 'CREDITS_AMOUNT';
   p_old := :OLD.credits_amount;
   p_new := :NEW.credits_amount;
   pk_pop_aud.ins_prov_pay_aud (p_aud_date,
                                p_column_name,
                                p_primary_key,
                                p_old,
                                p_new,
                                p_action,
                                p_username
                               );
   p_column_name := 'PROV_BAL_AMOUNT';
   p_old := :OLD.prov_bal_amount;
   p_new := :NEW.prov_bal_amount;
   pk_pop_aud.ins_prov_pay_aud (p_aud_date,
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
   pk_pop_aud.ins_prov_pay_aud (p_aud_date,
                                p_column_name,
                                p_primary_key,
                                p_old,
                                p_new,
                                p_action,
                                p_username
                               );
END prov_pay_iud;
/


CREATE OR REPLACE TRIGGER ILA500.TRIG_PROVIDER_PAYMENT_SEQ BEFORE INSERT ON ILA500.PROVIDER_PAYMENT
FOR EACH ROW
BEGIN
SELECT provider_payment_id_seq.NEXTVAL into :new.provider_payment_id FROM dual;
END;
/


DROP PUBLIC SYNONYM PROVIDER_PAYMENT;

CREATE OR REPLACE PUBLIC SYNONYM PROVIDER_PAYMENT FOR ILA500.PROVIDER_PAYMENT;


ALTER TABLE ILA500.PROVIDER_PAYMENT ADD (
  CONSTRAINT PROVIDER_PAYMENT_PK
  PRIMARY KEY
  (PROVIDER_PAYMENT_ID)
  USING INDEX ILA500.PROVIDER_PAYMENT_PK
  ENABLE VALIDATE);

GRANT ALTER, DELETE, INSERT, SELECT, UPDATE, ON COMMIT REFRESH, QUERY REWRITE ON ILA500.PROVIDER_PAYMENT TO EDM_USER;

GRANT SELECT ON ILA500.PROVIDER_PAYMENT TO ILA500_SELECT;

GRANT INSERT, SELECT ON ILA500.PROVIDER_PAYMENT TO ILA500_SINSERT;

GRANT DELETE, INSERT, SELECT, UPDATE ON ILA500.PROVIDER_PAYMENT TO ILA500_SIUD;

GRANT ALTER, DELETE, INDEX, INSERT, REFERENCES, SELECT, UPDATE, ON COMMIT REFRESH, QUERY REWRITE, DEBUG, FLASHBACK ON ILA500.PROVIDER_PAYMENT TO U207511;
