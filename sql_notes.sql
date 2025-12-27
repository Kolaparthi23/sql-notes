#where
select * from employee_salary;
select first_name,salary from  employee_salary where salary>50000; 
select first_name,salary from  employee_salary where salary>=50000;
select first_name,salary from  employee_salary where salary<50000; 

select * from employee_demographics
where gender!="female";
select * from employee_demographics
where birth_date > '1985-01-01';

-- AND OR NOT---
select * from employee_demographics
where birth_date > '1985-01-01' AND gender="female";
select * from employee_demographics
where birth_date > '1985-01-01' OR gender="female";
select * from employee_demographics
where (first_name="ann" and age=35) or age>55;

---- LIKE, %,_ ------
 select * from employee_demographics WHERE FIRST_NAME like "%ER%";
 select * from employee_demographics WHERE FIRST_NAME like "a%";
 select * from employee_demographics WHERE FIRST_NAME like "a__";
select * from employee_demographics WHERE FIRST_NAME like "%a___%";
select * from employee_demographics WHERE birth_date like "1994%";

#group by
select gender from employee_demographics group by gender;
select gender,avg(age) from employee_demographics group by gender;
select * from employee_salary;
select occupation,sum(salary) from employee_salary group by occupation
having occupation="office manager";
describe employee_salary;
select * from parks_departments;
 
 #order by
 select * from employee_salary order by employee_id;
 
 select * from employee_demographics;
 select * from employee_demographics order by gender;
 
 select first_name,gender,age from employee_demographics
 where gender="female"
 group by first_name,gender,age
 having age>30;
 
--- LIMIT ---
select * from employee_demographics limit 3;
select * from employee_demographics order by age asc limit 3;


---- INNER JOIN---- #CAN COMBINE TWO TABLES IF IT HAVE SIMILAR COLUMN MEANS SIMILAR DTATA
SELECT * FROM employee_demographics AS DEM JOIN employee_salary AS SAL
  on DEM.employee_id = SAL.employee_id;
SELECT sal.employee_id,salary,age FROM employee_demographics AS DEM JOIN employee_salary AS SAL
  on DEM.employee_id = SAL.employee_id;  
  
  ---- outer join ,left join,right join-----

seLECT * FROM employee_salary AS SAL left JOIN employee_demographics AS DEM
  on DEM.employee_id = SAL.employee_id; 
SELECT * FROM employee_demographics AS DEM left JOIN employee_salary AS SAL
  on DEM.employee_id = SAL.employee_id;


 select d.first_name,gender, avg(salary) over()
 from employee_salary as s join employee_demographics as d
 on s.employee_id=d.employee_id;
 
 select d.first_name, s.salary,d.gender, sum(salary)over(partition by d.gender order by d.first_name )
 from employee_salary as s join employee_demographics as d
 on s.employee_id=d.employee_id;
 
 select d.first_name, s.salary,d.gender, row_number() over(partition by d.first_name, s.salary,d.gender order by d.employee_id) as row_num
 from employee_salary 
 as s join employee_demographics as d
 on s.employee_id=d.employee_id
# where row_num=1
 
 
 