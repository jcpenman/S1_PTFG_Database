-- Update Shell Letter doc type ------
UPDATE ILA500_CONFIG_DATA SET CVAL = 'docx' WHERE ITEM_NAME = 'SHELL_TYPE';

-- New Shell letter Index --------------------------------
TRUNCATE TABLE ILA500.SHELL_LETTER;

Insert into  ILA500.SHELL_LETTER
   (DOC_ID, DOC_NAME, DOC_DESC, LAST_UPDATED_BY, LAST_UPDATED_ON)
 Values
   (1, 'PTFG01', 'Letter requesting more income evidence', 'ILA500', SYSDATE);

Insert into  ILA500.SHELL_LETTER
   (DOC_ID, DOC_NAME, DOC_DESC, LAST_UPDATED_BY, LAST_UPDATED_ON)
 Values
   (2, 'PTFG02', 'Evidence of benefits', 'ILA500', SYSDATE);

Insert into  ILA500.SHELL_LETTER
   (DOC_ID, DOC_NAME, DOC_DESC, LAST_UPDATED_BY, LAST_UPDATED_ON)
 Values
   (3, 'PTFG03', 'Letter requesting proof of no income', 'ILA500', SYSDATE);

Insert into  ILA500.SHELL_LETTER
   (DOC_ID, DOC_NAME, DOC_DESC, LAST_UPDATED_BY, LAST_UPDATED_ON)
 Values
   (4, 'PTFG04', 'Letter requesting evidence of self employed income', 'ILA500', SYSDATE);

Insert into  ILA500.SHELL_LETTER
   (DOC_ID, DOC_NAME, DOC_DESC, LAST_UPDATED_BY, LAST_UPDATED_ON)
 Values
   (5, 'PTFG05', 'Letter requesting proof of pension', 'ILA500', SYSDATE);

Insert into  ILA500.SHELL_LETTER
   (DOC_ID, DOC_NAME, DOC_DESC, LAST_UPDATED_BY, LAST_UPDATED_ON)
 Values
   (6, 'PTFG06', 'Return letter as payslips handwritten', 'ILA500', SYSDATE);

Insert into  ILA500.SHELL_LETTER
   (DOC_ID, DOC_NAME, DOC_DESC, LAST_UPDATED_BY, LAST_UPDATED_ON)
 Values
   (7, 'PTFG07', 'Request for income of prisoners', 'ILA500', SYSDATE);

Insert into  ILA500.SHELL_LETTER
   (DOC_ID, DOC_NAME, DOC_DESC, LAST_UPDATED_BY, LAST_UPDATED_ON)
 Values
   (8, 'PTFG08', 'Missing answers on PTFG application', 'ILA500', SYSDATE);

Insert into  ILA500.SHELL_LETTER
   (DOC_ID, DOC_NAME, DOC_DESC, LAST_UPDATED_BY, LAST_UPDATED_ON)
 Values
   (9, 'PTFG09', 'Letter requesting course details', 'ILA500', SYSDATE);

Insert into  ILA500.SHELL_LETTER
   (DOC_ID, DOC_NAME, DOC_DESC, LAST_UPDATED_BY, LAST_UPDATED_ON)
 Values
   (10, 'PTFG10', 'Letter requesting further residency docs', 'ILA500', SYSDATE);

Insert into  ILA500.SHELL_LETTER
   (DOC_ID, DOC_NAME, DOC_DESC, LAST_UPDATED_BY, LAST_UPDATED_ON)
 Values
   (11, 'PTFG11', 'SCQF 7-10 course not on Institution''s PTFG eligible list', 'ILA500', SYSDATE);

Insert into  ILA500.SHELL_LETTER
   (DOC_ID, DOC_NAME, DOC_DESC, LAST_UPDATED_BY, LAST_UPDATED_ON)
 Values
   (12, 'PTFG12', 'Letter advising student to call when ILA ends', 'ILA500', SYSDATE);

Insert into  ILA500.SHELL_LETTER
   (DOC_ID, DOC_NAME, DOC_DESC, LAST_UPDATED_BY, LAST_UPDATED_ON)
 Values
   (13, 'PTFG13', 'Late application with appeal letter 15/16 app 3 months', 'ILA500', SYSDATE);

Insert into  ILA500.SHELL_LETTER
   (DOC_ID, DOC_NAME, DOC_DESC, LAST_UPDATED_BY, LAST_UPDATED_ON)
 Values
   (14, 'PTFG14', 'Late application with appeal letter 16/17 app 6 months', 'ILA500', SYSDATE);

Insert into  ILA500.SHELL_LETTER
   (DOC_ID, DOC_NAME, DOC_DESC, LAST_UPDATED_BY, LAST_UPDATED_ON)
 Values
   (15, 'PTFG15', 'Generic rejection letter', 'ILA500', SYSDATE);

Insert into  ILA500.SHELL_LETTER
   (DOC_ID, DOC_NAME, DOC_DESC, LAST_UPDATED_BY, LAST_UPDATED_ON)
 Values
   (16, 'PTFG16', 'Letter rejecting late application 15/16 app 3 months', 'ILA500', SYSDATE);

Insert into  ILA500.SHELL_LETTER
   (DOC_ID, DOC_NAME, DOC_DESC, LAST_UPDATED_BY, LAST_UPDATED_ON)
 Values
   (17, 'PTFG17', 'Letter rejecting late application 16/17 app 6 months', 'ILA500', SYSDATE);

Insert into  ILA500.SHELL_LETTER
   (DOC_ID, DOC_NAME, DOC_DESC, LAST_UPDATED_BY, LAST_UPDATED_ON)
 Values
   (18, 'PTFG18', 'Rejection letter', 'ILA500', SYSDATE);

Insert into  ILA500.SHELL_LETTER
   (DOC_ID, DOC_NAME, DOC_DESC, LAST_UPDATED_BY, LAST_UPDATED_ON)
 Values
   (19, 'PTFG19', 'Rejection letter as income is over £25,000', 'ILA500', SYSDATE);

Insert into  ILA500.SHELL_LETTER
   (DOC_ID, DOC_NAME, DOC_DESC, LAST_UPDATED_BY, LAST_UPDATED_ON)
 Values
   (20, 'PTFG20', 'Rejection letter as not eligible on residency grounds', 'ILA500', SYSDATE);

Insert into  ILA500.SHELL_LETTER
   (DOC_ID, DOC_NAME, DOC_DESC, LAST_UPDATED_BY, LAST_UPDATED_ON)
 Values
   (21, 'PTFG21', 'Blank shell letter', 'ILA500', SYSDATE);

Insert into  ILA500.SHELL_LETTER
   (DOC_ID, DOC_NAME, DOC_DESC, LAST_UPDATED_BY, LAST_UPDATED_ON)
 Values
   (22, 'PTFG22', 'Email from Training Provider did not attend or withdrawn', 'ILA500', SYSDATE);

COMMIT;
