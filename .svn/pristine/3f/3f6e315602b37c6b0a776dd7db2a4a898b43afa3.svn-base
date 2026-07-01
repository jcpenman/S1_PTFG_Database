---------------------------- PTFG Defect 22 ----------------------------

update learner set hold_payments = 'N' where hold_payments is null;

alter table learner modify hold_payments varchar2(1) default 'N' not null;