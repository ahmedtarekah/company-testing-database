use company;
insert into student (fname,lname,ssn,bdate,address,gender, salary,superssn,dno)
values ('ahmed','hassan','102672','1988-03-01','20tgjjvj','M','20000','11236645','30');
insert into student
values ('mohamed','hassan','102672','1988-03-01','20tgjjvj','M','20000','11236645','30');
-- ------------------------------------------------------------------------------
select * from address;
-- ----------------------------------------------------------------------------------
update address set phone = 10263498 
where address_id = 5;
-- ----------------
delete from address where  phone = 10263498  ;
select * from customer;
select * from department;
select ssn ,fname,lname,dno from employee;
select * from department where mgrssn=223344;
select * from employee where salary >1500;
select fname,salary from employee where salary between 750 and 1300;
select ssn ,fname,lname,dno from employee where superssn= 321654 or superssn=223344;
select ssn ,fname,lname,dno from employee where superssn in (321654 , 223344);
select * from employee where fname like'_a%';
select * from employee where fname like'ahm_d%';
select fname,(salary*0.1)as bouns,salary from employee;
select concat(fname,' ',lname) as `full name` from employee where (salary*12)>10000;
select fname,(salary*0.1)as bouns,salary from employee order by ssn desc;
select distinct dno  from employee;
select distinct dno ,superssn from employee where dno is not null;
-- ------------------------------------------------------------------
-- ------------new ----------------------------------------------------
select fname,dname from employee,department where ssn=mgrssn;
select fname,dname from employee join department on ssn=mgrssn;
alter table department rename column dnum to dno;
select fname,dname from employee as e ,department as d where d.dno=e.dno;
select fname,pname from employee as e, works_on as w,project as p where  e.ssn=w.essn and w.pno=p.pnumber;
select fname,dname from employee as e left outer join department as d on d.dno=e.dno;
select fname,dname from employee as e right outer join department as d on d.dno=e.dno;
select fname,dname from employee as e left outer join department as d on d.dno=e.dno
union
select fname,dname from employee as e right outer join department as d on d.dno=e.dno;
select concat(e.fname,'',e.lname)as employee,concat(m.fname,'',m.lname)as supervisor from employee as e join employee as m on e.ssn=m.superssn;
select * from employee where salary  >(select salary from employee where fname='Maged' and lname='Raoof' );
select * from employee where salary >(select max(salary) from employee where fname='Maged' and lname='Raoof' );
select * from employee where salary >all(select salary from employee where dno='10');
select max(salary),min(salary) from employee;
select count(*) from employee;
select dname from employee,department where ssn=mgrssn  group by dname   order by dname;
create or replace view working_hour as select fname,lname,weekly_hours from employee,project,works_on where ssn=essn and pno=pnumber;
select * from working_hour;
update working_hour set fname='ali' where weekly_hours=6;
drop view working_hour;
create index emp on employee(fname);
show index from employee;
