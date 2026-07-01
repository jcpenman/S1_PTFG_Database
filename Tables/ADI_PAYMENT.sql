ALTER TABLE ILA500.ADI_PAYMENT
 DROP PRIMARY KEY CASCADE;

DROP TABLE ILA500.ADI_PAYMENT CASCADE CONSTRAINTS;

CREATE TABLE ILA500.ADI_PAYMENT
(
  ADI_PAYMENT_ID        NUMBER                  NOT NULL,
  PAYMENT_STATUS_ID     NUMBER                  DEFAULT 1                     NOT NULL,
  TOTAL_PAYMENT_AMOUNT  NUMBER(15,2)            DEFAULT 0                     NOT NULL,
  LAST_UPDATED_BY       VARCHAR2(25 BYTE)       DEFAULT USER                  NOT NULL,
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

COMMENT ON COLUMN ILA500.ADI_PAYMENT.ADI_PAYMENT_ID IS 'Unique record identifier';

COMMENT ON COLUMN ILA500.ADI_PAYMENT.PAYMENT_STATUS_ID IS 'Foreign key to payment status lookup table';

COMMENT ON COLUMN ILA500.ADI_PAYMENT.TOTAL_PAYMENT_AMOUNT IS 'Total amount paid to all institutions in a single bacs file';



CREATE UNIQUE INDEX ILA500.ADI_PAYMENT_PK ON ILA500.ADI_PAYMENT
(ADI_PAYMENT_ID)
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


CREATE OR REPLACE TRIGGER ILA500.TRIG_ADI_PAYMENT_SEQ BEFORE INSERT ON ILA500.ADI_PAYMENT
FOR EACH ROW
BEGIN
SELECT adi_payment_id_seq.NEXTVAL into :new.adi_payment_id FROM dual;
END;
/


CREATE OR REPLACE TRIGGER ILA500.ADI_PAY_IUD
   AFTER DELETE OR INSERT OR UPDATE OF adi_payment_id,
                                       payment_status_id,
                                       total_payment_amount,
                                       last_updated_by
   ON ILA500.ADI_PAYMENT    FOR EACH ROW
DECLARE
   p_aud_date      DATE                               := SYSDATE;
   p_column_name   adi_payment_aud.column_name%TYPE   := NULL;
   p_primary_key   adi_payment_aud.primary_key%TYPE   := :OLD.adi_payment_id;
   p_old           adi_payment_aud.OLD%TYPE           := NULL;
   p_new           adi_payment_aud.NEW%TYPE           := NULL;
   p_action        adi_payment_aud.action%TYPE        := NULL;
   p_username      adi_payment_aud.username%TYPE      := :NEW.last_updated_by;
BEGIN
   IF DELETING
   THEN
      p_action := 'D';
      p_username := :OLD.last_updated_by;
   ELSIF INSERTING
   THEN
      p_action := 'I';
      p_primary_key := :NEW.adi_payment_id;
   ELSIF UPDATING
   THEN
      p_action := 'U';
   END IF;

   p_column_name := 'ADI_PAYMENT_ID';
   p_old := :OLD.adi_payment_id;
   p_new := :NEW.adi_payment_id;
   pk_pop_aud.ins_adi_pay_aud (p_aud_date,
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
   pk_pop_aud.ins_adi_pay_aud (p_aud_date,
                               p_column_name,
                               p_primary_key,
                               p_old,
                               p_new,
                               p_action,
                               p_username
                              );
   p_column_name := 'TOTAL_PAYMENT_AMOUNT';
   p_old := :OLD.total_payment_amount;
   p_new := :NEW.total_payment_amount;
   pk_pop_aud.ins_adi_pay_aud (p_aud_date,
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
   pk_pop_aud.ins_adi_pay_aud (p_aud_date,
                               p_column_name,
                               p_primary_key,
                               p_old,
                               p_new,
                               p_action,
                               p_username
                              );
END adi_pay_iud;
/


DROP PUBLIC SYNONYM ADI_PAYMENT;

CREATE OR REPLACE PUBLIC SYNONYM ADI_PAYMENT FOR ILA500.ADI_PAYMENT;


ALTER TABLE ILA500.ADI_PAYMENT ADD (
  CONSTRAINT ADI_PAYMENT_PK
  PRIMARY KEY
  (ADI_PAYMENT_ID)
  USING INDEX ILA500.ADI_PAYMENT_PK
  ENABLE VALIDATE);

GRANT ALTER, DELETE, INSERT, SELECT, UPDATE, ON COMMIT REFRESH, QUERY REWRITE ON ILA500.ADI_PAYMENT TO EDM_USER;

GRANT SELECT ON ILA500.ADI_PAYMENT TO ILA500_SELECT;

GRANT INSERT, SELECT ON ILA500.ADI_PAYMENT TO ILA500_SINSERT;

GRANT DELETE, INSERT, SELECT, UPDATE ON ILA500.ADI_PAYMENT TO ILA500_SIUD;

GRANT ALTER, DELETE, INDEX, INSERT, REFERENCES, SELECT, UPDATE, ON COMMIT REFRESH, QUERY REWRITE, DEBUG, FLASHBACK ON ILA500.ADI_PAYMENT TO U207511;
