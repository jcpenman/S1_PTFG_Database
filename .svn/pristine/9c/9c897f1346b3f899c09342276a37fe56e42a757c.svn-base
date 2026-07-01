ALTER TABLE ILA500.PROVIDER
 DROP PRIMARY KEY CASCADE;

DROP TABLE ILA500.PROVIDER CASCADE CONSTRAINTS;

CREATE TABLE ILA500.PROVIDER
(
  PROVIDER_ID                    NUMBER(10)     NOT NULL,
  PROVIDER_NAME                  VARCHAR2(50 BYTE) NOT NULL,
  PROVIDER_HOUSE_NO_OR_NAME      VARCHAR2(32 BYTE),
  PROVIDER_ADDR_L1               VARCHAR2(65 BYTE),
  PROVIDER_ADDR_L2               VARCHAR2(65 BYTE),
  PROVIDER_ADDR_L3               VARCHAR2(32 BYTE),
  PROVIDER_ADDR_L4               VARCHAR2(32 BYTE),
  PROVIDER_POST_CODE             VARCHAR2(8 BYTE),
  PROVIDER_TEL_NO                VARCHAR2(15 BYTE),
  PROVIDER_FAX_NO                VARCHAR2(15 BYTE),
  BANK_SORT_CODE                 VARCHAR2(6 BYTE),
  BANK_ACCOUNT_NO                VARCHAR2(10 BYTE),
  MAIN_CONTACT_NAME              VARCHAR2(50 BYTE) NOT NULL,
  MAIN_CONTACT_POSITION          VARCHAR2(30 BYTE),
  MAIN_CONTACT_HOUSE_NO_OR_NAME  VARCHAR2(32 BYTE),
  MAIN_CONTACT_ADDR_L1           VARCHAR2(65 BYTE),
  MAIN_CONTACT_ADDR_L2           VARCHAR2(65 BYTE),
  MAIN_CONTACT_ADDR_L3           VARCHAR2(32 BYTE),
  MAIN_CONTACT_ADDR_L4           VARCHAR2(32 BYTE),
  MAIN_CONTACT_POST_CODE         VARCHAR2(8 BYTE),
  MAIN_CONTACT_TEL_NO            VARCHAR2(15 BYTE),
  MAIN_CONTACT_FAX_NO            VARCHAR2(15 BYTE),
  MAIN_CONTACT_EMAIL             VARCHAR2(80 BYTE),
  FIN_CONTACT_NAME               VARCHAR2(50 BYTE) NOT NULL,
  FIN_CONTACT_POSITION           VARCHAR2(30 BYTE),
  FIN_CONTACT_HOUSE_NO_OR_NAME   VARCHAR2(32 BYTE),
  FIN_CONTACT_ADDR_L1            VARCHAR2(65 BYTE),
  FIN_CONTACT_ADDR_L2            VARCHAR2(65 BYTE),
  FIN_CONTACT_ADDR_L3            VARCHAR2(32 BYTE),
  FIN_CONTACT_ADDR_L4            VARCHAR2(32 BYTE),
  FIN_CONTACT_POST_CODE          VARCHAR2(8 BYTE),
  FIN_CONTACT_TEL_NO             VARCHAR2(15 BYTE),
  FIN_CONTACT_FAX_NO             VARCHAR2(15 BYTE),
  FIN_CONTACT_EMAIL              VARCHAR2(80 BYTE) NOT NULL,
  SUSPEND_PAYMENTS               VARCHAR2(1 BYTE) DEFAULT 'N',
  SUSPEND_LETTERS                VARCHAR2(1 BYTE) DEFAULT 'N',
  PROV_TYPE_ID                   NUMBER(10)     NOT NULL,
  PROV_STATUS_ID                 NUMBER(10)     NOT NULL,
  OUTSTANDING_AMOUNT             NUMBER(15,2)   DEFAULT 0                     NOT NULL,
  LAST_UPDATED_BY                VARCHAR2(15 BYTE) DEFAULT USER NOT NULL,
  LAST_UPDATED_ON                DATE           DEFAULT SYSDATE               NOT NULL,
  SECUREZIP_PASSWORD             VARCHAR2(12 BYTE)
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

COMMENT ON TABLE ILA500.PROVIDER IS 'Table holding each learning provider providing ILA500 eligible courses';

COMMENT ON COLUMN ILA500.PROVIDER.PROVIDER_ID IS 'Unique identifier for each learning provider';

COMMENT ON COLUMN ILA500.PROVIDER.PROVIDER_NAME IS 'Name of learning provider';

COMMENT ON COLUMN ILA500.PROVIDER.PROVIDER_HOUSE_NO_OR_NAME IS 'Learning provider house number or name';

COMMENT ON COLUMN ILA500.PROVIDER.PROVIDER_ADDR_L1 IS 'Line 1 of learning providers address';

COMMENT ON COLUMN ILA500.PROVIDER.PROVIDER_ADDR_L2 IS 'Line 2 of learning providers address';

COMMENT ON COLUMN ILA500.PROVIDER.PROVIDER_ADDR_L3 IS 'Line 3 of learning providers address';

COMMENT ON COLUMN ILA500.PROVIDER.PROVIDER_ADDR_L4 IS 'Line 4 of learning providers address';

COMMENT ON COLUMN ILA500.PROVIDER.PROVIDER_POST_CODE IS 'learning providers post code';

COMMENT ON COLUMN ILA500.PROVIDER.PROVIDER_TEL_NO IS 'learning providers telephone number';

COMMENT ON COLUMN ILA500.PROVIDER.PROVIDER_FAX_NO IS 'learning providers fax number';

COMMENT ON COLUMN ILA500.PROVIDER.BANK_SORT_CODE IS 'learning providers bank sort code';

COMMENT ON COLUMN ILA500.PROVIDER.BANK_ACCOUNT_NO IS 'learning providers bank account number';

COMMENT ON COLUMN ILA500.PROVIDER.MAIN_CONTACT_NAME IS 'learning providers - main point of contact';

COMMENT ON COLUMN ILA500.PROVIDER.MAIN_CONTACT_POSITION IS 'learning providers - main point of contact''s job title';

COMMENT ON COLUMN ILA500.PROVIDER.MAIN_CONTACT_HOUSE_NO_OR_NAME IS 'learning providers - main point of contact''s house number or name';

COMMENT ON COLUMN ILA500.PROVIDER.MAIN_CONTACT_ADDR_L1 IS 'learning providers - main point of contact''s 1st line of address';

COMMENT ON COLUMN ILA500.PROVIDER.MAIN_CONTACT_ADDR_L2 IS 'learning providers - main point of contact''s 2nd line of address';

COMMENT ON COLUMN ILA500.PROVIDER.MAIN_CONTACT_ADDR_L3 IS 'learning providers - main point of contact''s 3rd line of address';

COMMENT ON COLUMN ILA500.PROVIDER.MAIN_CONTACT_ADDR_L4 IS 'learning providers - main point of contact''s 4th line of address';

COMMENT ON COLUMN ILA500.PROVIDER.MAIN_CONTACT_POST_CODE IS 'learning providers - main point of contact''s post code';

COMMENT ON COLUMN ILA500.PROVIDER.MAIN_CONTACT_TEL_NO IS 'learning providers -  main point of contact''s telephone number';

COMMENT ON COLUMN ILA500.PROVIDER.MAIN_CONTACT_FAX_NO IS 'learning providers -  main point of contact''s fax number';

COMMENT ON COLUMN ILA500.PROVIDER.MAIN_CONTACT_EMAIL IS 'learning providers - main point of contact''s email address';

COMMENT ON COLUMN ILA500.PROVIDER.FIN_CONTACT_NAME IS 'learning providers - finance dept point of contact';

COMMENT ON COLUMN ILA500.PROVIDER.FIN_CONTACT_POSITION IS 'learning providers - finance dept point of contact''s job title';

COMMENT ON COLUMN ILA500.PROVIDER.FIN_CONTACT_HOUSE_NO_OR_NAME IS 'learning providers - finance dept point of contact''s house number or name';

COMMENT ON COLUMN ILA500.PROVIDER.FIN_CONTACT_ADDR_L1 IS 'learning providers - finance dept point of contact''s 1st line of address';

COMMENT ON COLUMN ILA500.PROVIDER.FIN_CONTACT_ADDR_L2 IS 'learning providers - finance dept point of contact''s 2nd line of address';

COMMENT ON COLUMN ILA500.PROVIDER.FIN_CONTACT_ADDR_L3 IS 'learning providers - finance dept point of contact''s 3rd line of address';

COMMENT ON COLUMN ILA500.PROVIDER.FIN_CONTACT_ADDR_L4 IS 'learning providers - finance dept point of contact''s 4th line of address';

COMMENT ON COLUMN ILA500.PROVIDER.FIN_CONTACT_POST_CODE IS 'learning providers - finance dept point of contact''s post code';

COMMENT ON COLUMN ILA500.PROVIDER.FIN_CONTACT_TEL_NO IS 'learning providers - finance dept point of contact''s telephone number';

COMMENT ON COLUMN ILA500.PROVIDER.FIN_CONTACT_FAX_NO IS 'learning providers - finance dept point of contact''s fax number';

COMMENT ON COLUMN ILA500.PROVIDER.FIN_CONTACT_EMAIL IS 'learning providers - finance dept point of contact''s email address';

COMMENT ON COLUMN ILA500.PROVIDER.SUSPEND_PAYMENTS IS 'Hold payments to learning provider indicator Y or N';

COMMENT ON COLUMN ILA500.PROVIDER.SUSPEND_LETTERS IS 'Hold letters to learning provider indicator Y or N';

COMMENT ON COLUMN ILA500.PROVIDER.PROV_TYPE_ID IS 'The type of learning provider. This should be Higher Education, Further Education or Private';

COMMENT ON COLUMN ILA500.PROVIDER.PROV_STATUS_ID IS 'This should be active or inactive';

COMMENT ON COLUMN ILA500.PROVIDER.LAST_UPDATED_BY IS 'The user to last update or insert a row on the provider table';

COMMENT ON COLUMN ILA500.PROVIDER.LAST_UPDATED_ON IS 'The date of the latest update or insert on the provider table';



CREATE UNIQUE INDEX ILA500.PROVIDER_PK ON ILA500.PROVIDER
(PROVIDER_ID)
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


CREATE OR REPLACE TRIGGER ILA500.PROV_IUD
   AFTER DELETE OR INSERT OR UPDATE OF provider_id,
                                       provider_name,
                                       provider_house_no_or_name,
                                       provider_addr_l1,
                                       provider_addr_l2,
                                       provider_addr_l3,
                                       provider_addr_l4,
                                       provider_post_code,
                                       provider_tel_no,
                                       provider_fax_no,
                                       bank_sort_code,
                                       bank_account_no,
                                       main_contact_name,
                                       main_contact_position,
                                       main_contact_house_no_or_name,
                                       main_contact_addr_l1,
                                       main_contact_addr_l2,
                                       main_contact_addr_l3,
                                       main_contact_addr_l4,
                                       main_contact_post_code,
                                       main_contact_tel_no,
                                       main_contact_fax_no,
                                       main_contact_email,
                                       fin_contact_name,
                                       fin_contact_position,
                                       fin_contact_house_no_or_name,
                                       fin_contact_addr_l1,
                                       fin_contact_addr_l2,
                                       fin_contact_addr_l3,
                                       fin_contact_addr_l4,
                                       fin_contact_post_code,
                                       fin_contact_tel_no,
                                       fin_contact_fax_no,
                                       fin_contact_email,
                                       suspend_payments,
                                       suspend_letters,
                                       prov_type_id,
                                       prov_status_id,
                                       outstanding_amount,
                                       last_updated_by
   ON ILA500.PROVIDER    FOR EACH ROW
DECLARE
   p_aud_date      DATE                            := SYSDATE;
   p_column_name   provider_aud.column_name%TYPE   := NULL;
   p_primary_key   provider_aud.primary_key%TYPE   := :OLD.provider_id;
   p_old           provider_aud.OLD%TYPE           := NULL;
   p_new           provider_aud.NEW%TYPE           := NULL;
   p_action        provider_aud.action%TYPE        := NULL;
   p_username      provider_aud.username%TYPE      := :NEW.last_updated_by;
BEGIN
   IF DELETING
   THEN
      p_action := 'D';
      p_username := :OLD.last_updated_by;
   ELSIF INSERTING
   THEN
      p_action := 'I';
      p_primary_key := :NEW.provider_id;
   ELSIF UPDATING
   THEN
      p_action := 'U';
   END IF;

   p_column_name := 'PROVIDER_ID';
   p_old := :OLD.provider_id;
   p_new := :NEW.provider_id;
   pk_pop_aud.ins_prov_aud (p_aud_date,
                            p_column_name,
                            p_primary_key,
                            p_old,
                            p_new,
                            p_action,
                            p_username
                           );
   p_column_name := 'PROVIDER_NAME';
   p_old := :OLD.provider_name;
   p_new := :NEW.provider_name;
   pk_pop_aud.ins_prov_aud (p_aud_date,
                            p_column_name,
                            p_primary_key,
                            p_old,
                            p_new,
                            p_action,
                            p_username
                           );
   p_column_name := 'PROVIDER_HOUSE_NO_OR_NAME';
   p_old := :OLD.provider_house_no_or_name;
   p_new := :NEW.provider_house_no_or_name;
   pk_pop_aud.ins_prov_aud (p_aud_date,
                            p_column_name,
                            p_primary_key,
                            p_old,
                            p_new,
                            p_action,
                            p_username
                           );
   p_column_name := 'PROVIDER_ADDR_L1';
   p_old := :OLD.provider_addr_l1;
   p_new := :NEW.provider_addr_l1;
   pk_pop_aud.ins_prov_aud (p_aud_date,
                            p_column_name,
                            p_primary_key,
                            p_old,
                            p_new,
                            p_action,
                            p_username
                           );
   p_column_name := 'PROVIDER_ADDR_L2';
   p_old := :OLD.provider_addr_l2;
   p_new := :NEW.provider_addr_l2;
   pk_pop_aud.ins_prov_aud (p_aud_date,
                            p_column_name,
                            p_primary_key,
                            p_old,
                            p_new,
                            p_action,
                            p_username
                           );
   p_column_name := 'PROVIDER_ADDR_L3';
   p_old := :OLD.provider_addr_l3;
   p_new := :NEW.provider_addr_l3;
   pk_pop_aud.ins_prov_aud (p_aud_date,
                            p_column_name,
                            p_primary_key,
                            p_old,
                            p_new,
                            p_action,
                            p_username
                           );
   p_column_name := 'PROVIDER_ADDR_L4';
   p_old := :OLD.provider_addr_l4;
   p_new := :NEW.provider_addr_l4;
   pk_pop_aud.ins_prov_aud (p_aud_date,
                            p_column_name,
                            p_primary_key,
                            p_old,
                            p_new,
                            p_action,
                            p_username
                           );
   p_column_name := 'PROVIDER_POST_CODE';
   p_old := :OLD.provider_post_code;
   p_new := :NEW.provider_post_code;
   pk_pop_aud.ins_prov_aud (p_aud_date,
                            p_column_name,
                            p_primary_key,
                            p_old,
                            p_new,
                            p_action,
                            p_username
                           );
   p_column_name := 'PROVIDER_TEL_NO';
   p_old := :OLD.provider_tel_no;
   p_new := :NEW.provider_tel_no;
   pk_pop_aud.ins_prov_aud (p_aud_date,
                            p_column_name,
                            p_primary_key,
                            p_old,
                            p_new,
                            p_action,
                            p_username
                           );
   p_column_name := 'PROVIDER_FAX_NO';
   p_old := :OLD.provider_fax_no;
   p_new := :NEW.provider_fax_no;
   pk_pop_aud.ins_prov_aud (p_aud_date,
                            p_column_name,
                            p_primary_key,
                            p_old,
                            p_new,
                            p_action,
                            p_username
                           );
   p_column_name := 'BANK_SORT_CODE';
   p_old := :OLD.bank_sort_code;
   p_new := :NEW.bank_sort_code;
   pk_pop_aud.ins_prov_aud (p_aud_date,
                            p_column_name,
                            p_primary_key,
                            p_old,
                            p_new,
                            p_action,
                            p_username
                           );
   p_column_name := 'BANK_ACCOUNT_NO';
   p_old := :OLD.bank_account_no;
   p_new := :NEW.bank_account_no;
   pk_pop_aud.ins_prov_aud (p_aud_date,
                            p_column_name,
                            p_primary_key,
                            p_old,
                            p_new,
                            p_action,
                            p_username
                           );
   p_column_name := 'MAIN_CONTACT_NAME';
   p_old := :OLD.main_contact_name;
   p_new := :NEW.main_contact_name;
   pk_pop_aud.ins_prov_aud (p_aud_date,
                            p_column_name,
                            p_primary_key,
                            p_old,
                            p_new,
                            p_action,
                            p_username
                           );
   p_column_name := 'MAIN_CONTACT_POSITION';
   p_old := :OLD.main_contact_position;
   p_new := :NEW.main_contact_position;
   pk_pop_aud.ins_prov_aud (p_aud_date,
                            p_column_name,
                            p_primary_key,
                            p_old,
                            p_new,
                            p_action,
                            p_username
                           );
   p_column_name := 'MAIN_CONTACT_HOUSE_NO_OR_NAME';
   p_old := :OLD.main_contact_house_no_or_name;
   p_new := :NEW.main_contact_house_no_or_name;
   pk_pop_aud.ins_prov_aud (p_aud_date,
                            p_column_name,
                            p_primary_key,
                            p_old,
                            p_new,
                            p_action,
                            p_username
                           );
   p_column_name := 'MAIN_CONTACT_ADDR_L1';
   p_old := :OLD.main_contact_addr_l1;
   p_new := :NEW.main_contact_addr_l1;
   pk_pop_aud.ins_prov_aud (p_aud_date,
                            p_column_name,
                            p_primary_key,
                            p_old,
                            p_new,
                            p_action,
                            p_username
                           );
   p_column_name := 'MAIN_CONTACT_ADDR_L2';
   p_old := :OLD.main_contact_addr_l2;
   p_new := :NEW.main_contact_addr_l2;
   pk_pop_aud.ins_prov_aud (p_aud_date,
                            p_column_name,
                            p_primary_key,
                            p_old,
                            p_new,
                            p_action,
                            p_username
                           );
   p_column_name := 'MAIN_CONTACT_ADDR_L3';
   p_old := :OLD.main_contact_addr_l3;
   p_new := :NEW.main_contact_addr_l3;
   pk_pop_aud.ins_prov_aud (p_aud_date,
                            p_column_name,
                            p_primary_key,
                            p_old,
                            p_new,
                            p_action,
                            p_username
                           );
   p_column_name := 'MAIN_CONTACT_ADDR_L4';
   p_old := :OLD.main_contact_addr_l4;
   p_new := :NEW.main_contact_addr_l4;
   pk_pop_aud.ins_prov_aud (p_aud_date,
                            p_column_name,
                            p_primary_key,
                            p_old,
                            p_new,
                            p_action,
                            p_username
                           );
   p_column_name := 'MAIN_CONTACT_POST_CODE';
   p_old := :OLD.main_contact_post_code;
   p_new := :NEW.main_contact_post_code;
   pk_pop_aud.ins_prov_aud (p_aud_date,
                            p_column_name,
                            p_primary_key,
                            p_old,
                            p_new,
                            p_action,
                            p_username
                           );
   p_column_name := 'MAIN_CONTACT_TEL_NO';
   p_old := :OLD.main_contact_tel_no;
   p_new := :NEW.main_contact_tel_no;
   pk_pop_aud.ins_prov_aud (p_aud_date,
                            p_column_name,
                            p_primary_key,
                            p_old,
                            p_new,
                            p_action,
                            p_username
                           );
   p_column_name := 'MAIN_CONTACT_FAX_NO';
   p_old := :OLD.main_contact_fax_no;
   p_new := :NEW.main_contact_fax_no;
   pk_pop_aud.ins_prov_aud (p_aud_date,
                            p_column_name,
                            p_primary_key,
                            p_old,
                            p_new,
                            p_action,
                            p_username
                           );
   p_column_name := 'MAIN_CONTACT_EMAIL';
   p_old := :OLD.main_contact_email;
   p_new := :NEW.main_contact_email;
   pk_pop_aud.ins_prov_aud (p_aud_date,
                            p_column_name,
                            p_primary_key,
                            p_old,
                            p_new,
                            p_action,
                            p_username
                           );
   p_column_name := 'FIN_CONTACT_NAME';
   p_old := :OLD.fin_contact_name;
   p_new := :NEW.fin_contact_name;
   pk_pop_aud.ins_prov_aud (p_aud_date,
                            p_column_name,
                            p_primary_key,
                            p_old,
                            p_new,
                            p_action,
                            p_username
                           );
   p_column_name := 'FIN_CONTACT_POSITION';
   p_old := :OLD.fin_contact_position;
   p_new := :NEW.fin_contact_position;
   pk_pop_aud.ins_prov_aud (p_aud_date,
                            p_column_name,
                            p_primary_key,
                            p_old,
                            p_new,
                            p_action,
                            p_username
                           );
   p_column_name := 'FIN_CONTACT_HOUSE_NO_OR_NAME';
   p_old := :OLD.fin_contact_house_no_or_name;
   p_new := :NEW.fin_contact_house_no_or_name;
   pk_pop_aud.ins_prov_aud (p_aud_date,
                            p_column_name,
                            p_primary_key,
                            p_old,
                            p_new,
                            p_action,
                            p_username
                           );
   p_column_name := 'FIN_CONTACT_ADDR_L1';
   p_old := :OLD.fin_contact_addr_l1;
   p_new := :NEW.fin_contact_addr_l1;
   pk_pop_aud.ins_prov_aud (p_aud_date,
                            p_column_name,
                            p_primary_key,
                            p_old,
                            p_new,
                            p_action,
                            p_username
                           );
   p_column_name := 'FIN_CONTACT_ADDR_L2';
   p_old := :OLD.fin_contact_addr_l2;
   p_new := :NEW.fin_contact_addr_l2;
   pk_pop_aud.ins_prov_aud (p_aud_date,
                            p_column_name,
                            p_primary_key,
                            p_old,
                            p_new,
                            p_action,
                            p_username
                           );
   p_column_name := 'FIN_CONTACT_ADDR_L3';
   p_old := :OLD.fin_contact_addr_l3;
   p_new := :NEW.fin_contact_addr_l3;
   pk_pop_aud.ins_prov_aud (p_aud_date,
                            p_column_name,
                            p_primary_key,
                            p_old,
                            p_new,
                            p_action,
                            p_username
                           );
   p_column_name := 'FIN_CONTACT_ADDR_L4';
   p_old := :OLD.fin_contact_addr_l4;
   p_new := :NEW.fin_contact_addr_l4;
   pk_pop_aud.ins_prov_aud (p_aud_date,
                            p_column_name,
                            p_primary_key,
                            p_old,
                            p_new,
                            p_action,
                            p_username
                           );
   p_column_name := 'FIN_CONTACT_POST_CODE';
   p_old := :OLD.fin_contact_post_code;
   p_new := :NEW.fin_contact_post_code;
   pk_pop_aud.ins_prov_aud (p_aud_date,
                            p_column_name,
                            p_primary_key,
                            p_old,
                            p_new,
                            p_action,
                            p_username
                           );
   p_column_name := 'FIN_CONTACT_TEL_NO';
   p_old := :OLD.fin_contact_tel_no;
   p_new := :NEW.fin_contact_tel_no;
   pk_pop_aud.ins_prov_aud (p_aud_date,
                            p_column_name,
                            p_primary_key,
                            p_old,
                            p_new,
                            p_action,
                            p_username
                           );
   p_column_name := 'FIN_CONTACT_FAX_NO';
   p_old := :OLD.fin_contact_fax_no;
   p_new := :NEW.fin_contact_fax_no;
   pk_pop_aud.ins_prov_aud (p_aud_date,
                            p_column_name,
                            p_primary_key,
                            p_old,
                            p_new,
                            p_action,
                            p_username
                           );
   p_column_name := 'FIN_CONTACT_EMAIL';
   p_old := :OLD.fin_contact_email;
   p_new := :NEW.fin_contact_email;
   pk_pop_aud.ins_prov_aud (p_aud_date,
                            p_column_name,
                            p_primary_key,
                            p_old,
                            p_new,
                            p_action,
                            p_username
                           );
   p_column_name := 'SUSPEND_PAYMENTS';
   p_old := :OLD.suspend_payments;
   p_new := :NEW.suspend_payments;
   pk_pop_aud.ins_prov_aud (p_aud_date,
                            p_column_name,
                            p_primary_key,
                            p_old,
                            p_new,
                            p_action,
                            p_username
                           );
   p_column_name := 'SUSPEND_LETTERS';
   p_old := :OLD.suspend_letters;
   p_new := :NEW.suspend_letters;
   pk_pop_aud.ins_prov_aud (p_aud_date,
                            p_column_name,
                            p_primary_key,
                            p_old,
                            p_new,
                            p_action,
                            p_username
                           );
   p_column_name := 'PROV_TYPE_ID';
   p_old := :OLD.prov_type_id;
   p_new := :NEW.prov_type_id;
   pk_pop_aud.ins_prov_aud (p_aud_date,
                            p_column_name,
                            p_primary_key,
                            p_old,
                            p_new,
                            p_action,
                            p_username
                           );
   p_column_name := 'PROV_STATUS_ID';
   p_old := :OLD.prov_status_id;
   p_new := :NEW.prov_status_id;
   pk_pop_aud.ins_prov_aud (p_aud_date,
                            p_column_name,
                            p_primary_key,
                            p_old,
                            p_new,
                            p_action,
                            p_username
                           );
   p_column_name := 'OUTSTANDING_AMOUNT';
   p_old := :OLD.outstanding_amount;
   p_new := :NEW.outstanding_amount;
   pk_pop_aud.ins_prov_aud (p_aud_date,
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
   pk_pop_aud.ins_prov_aud (p_aud_date,
                            p_column_name,
                            p_primary_key,
                            p_old,
                            p_new,
                            p_action,
                            p_username
                           );
END prov_iud;
/


DROP PUBLIC SYNONYM PROVIDER;

CREATE OR REPLACE PUBLIC SYNONYM PROVIDER FOR ILA500.PROVIDER;


ALTER TABLE ILA500.PROVIDER ADD (
  CONSTRAINT PROVIDER_PK
  PRIMARY KEY
  (PROVIDER_ID)
  USING INDEX ILA500.PROVIDER_PK
  ENABLE VALIDATE);

GRANT ALTER, DELETE, INSERT, SELECT, UPDATE, ON COMMIT REFRESH, QUERY REWRITE ON ILA500.PROVIDER TO EDM_USER;

GRANT ALTER, DELETE, INDEX, INSERT, REFERENCES, SELECT, UPDATE, ON COMMIT REFRESH, QUERY REWRITE, DEBUG, FLASHBACK ON ILA500.PROVIDER TO U207511;
