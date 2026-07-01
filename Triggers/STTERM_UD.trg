DROP TRIGGER SGAS.STTERM_UD;

CREATE OR REPLACE TRIGGER SGAS.STTERM_UD
 AFTER
 INSERT OR DELETE OR UPDATE OF ADDR_L1, ADDR_L2, ADDR_L3, ADDR_L4, HOUSE_NO_NAME, POST_CODE
 ON SGAS.STUD_TERM_ADDR  REFERENCING OLD AS OLD NEW AS NEW
 FOR EACH ROW
DECLARE
    P_TABLE_NAME         VARCHAR2(32)         := 'STUD_TERM_ADDR';
    P_COLUMN_NAME       VARCHAR2(32)        := NULL;
    P_OLD            STUD_AUD.OLD%TYPE        := NULL;
    P_ACTION        STUD_AUD.ACTION%TYPE        := NULL;
    P_NEW            STUD_AUD.NEW%TYPE        := NULL;
    P_STUD_REF_NO        STUD_AUD.STUD_REF_NO%TYPE    := :OLD.STUD_REF_NO;
    v_updated VARCHAR2(1) := 'N';
BEGIN
P_ACTION    := 'U';
IF INSERTING THEN
    P_STUD_REF_NO := :NEW.STUD_REF_NO;
    Telephony_Support.UPDATE_TELE(P_STUD_REF_NO, P_ACTION, P_TABLE_NAME);
ELSIF UPDATING THEN
    --
    P_COLUMN_NAME     := 'TERM_HOUSE_NO';
    P_OLD        := :OLD.HOUSE_NO_NAME;
    p_NEW        := :NEW.HOUSE_NO_NAME;
    IF :OLD.HOUSE_NO_NAME <> :NEW.HOUSE_NO_NAME THEN
        v_updated := 'Y';
    END IF;
    --
    P_COLUMN_NAME     := 'TERM_ADDR_L1';
    P_OLD        := :OLD.ADDR_L1;
    p_NEW        := :NEW.ADDR_L1;
    IF :OLD.ADDR_L1 <> :NEW.ADDR_L1 THEN
        v_updated := 'Y';
    END IF;
    --
    P_COLUMN_NAME     := 'TERM_ADDR_L2';
    P_OLD        := :OLD.ADDR_L2;
    p_NEW        := :NEW.ADDR_L2;
    IF NVL(:OLD.ADDR_L2,'BLANK') <> NVL(:NEW.ADDR_L2,'BLANK') THEN
        v_updated := 'Y';
    END IF;
    --
    P_COLUMN_NAME     := 'TERM_ADDR_L3';
    P_OLD        := :OLD.ADDR_L3;
    p_NEW        := :NEW.ADDR_L3;
    IF NVL(:OLD.ADDR_L3,'BLANK') <> NVL(:NEW.ADDR_L3,'BLANK') THEN
        v_updated := 'Y';
    END IF;
    --
    P_COLUMN_NAME     := 'TERM_ADDR_L4';
    P_OLD        := :OLD.ADDR_L4;
    p_NEW        := :NEW.ADDR_L4;
    IF NVL(:OLD.ADDR_L4,'BLANK') <> NVL(:NEW.ADDR_L4,'BLANK') THEN
        v_updated := 'Y';
    END IF;
    --
    P_COLUMN_NAME     := 'TERM_POST_CODE';
    P_OLD        := :OLD.POST_CODE;
    p_NEW        := :NEW.POST_CODE;
    IF NVL(:OLD.POST_CODE,'BLANK') <> NVL(:NEW.POST_CODE,'BLANK') THEN
        v_updated := 'Y';
    END IF;
    --
    IF v_updated = 'Y' THEN
     Telephony_Support.UPDATE_TELE(P_STUD_REF_NO, P_ACTION, P_TABLE_NAME);
    END IF;
END IF;
END STTERM_UD;
/
