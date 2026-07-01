Alter table ILA500.PAYMENT_REPORT_ARCHIVE add fees_calculated NUMBER default null;
Alter table ILA500.PAYMENT_REPORT_ARCHIVE add fees_alreadypaid NUMBER default null;
Alter table ILA500.PAYMENT_REPORT_ARCHIVE modify course_type VARCHAR2(50) null;
COMMIT;
