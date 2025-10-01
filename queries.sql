CREATE DATABASE ORG ;
SHOW DATABASES ;

USE ORG;

CREATE TABLE WORKER(
	WORKER_ID INT NOT NULL PRIMARY KEY AUTO_INCREMENT , 
    FIRST_NAME CHAR(25),
    LAST_NAME CHAR(25), 
    SALARY INT(15),
    JOINING_DATE DATETIME , 
    DEPERTMENT CHAR(25)
);

DROP TABLE IF EXISTS WORKER ; 

INSERT INTO WORKER (WORKER_ID , FIRST_NAME , LAST_NAME , SALARY , JOINING_DATE , DEPERTMENT ) 
	VALUES (001 , 'MONIKA' , 'ARORA' , 1000000 , '14-02-20 09.00.00' , 'HR'),
		(002 , 'PARTH' , 'SHARMA' , 90000 , '14-02-20 09.00.00' , 'ADMIN'),
		(003 , 'ANSHUL' , 'JANGID' , 1200000 , '14-02-20 09.00.00' , 'SALES'),
		(004 , 'SUDH' , 'ARORA' , 20000 , '14-02-20 09.00.00' , 'MANAGEMENT'),
		(005 , 'ARYAN' , 'SHARMA' , 1300000 , '14-02-20 09.00.00' , 'DEVELOPMENT'),
        (006 , 'TANMAY' , 'JAIN' , 1000000 , '14-02-20 09.00.00' , 'ADMIN');
        
CREATE TABLE BONUS(
	WORKER_REF_ID INT , 
    BONOUS_AMOUNT INT(10),
    BONOUS_DATE DATETIME , 
    FOREIGN KEY (WORKER_REF_ID) REFERENCES WORKER (WORKER_ID) ON DELETE CASCADE 
);

DROP TABLE IF EXISTS BONUS ;

INSERT INTO BONUS (WORKER_REF_ID , BONOUS_AMOUNT , BONOUS_DATE )
VALUES 
	(001 , 5000 , '16-02-20' ),
    (002 , 3000 , '16-06-11' ),
    (003 , 4000 , '16-02-20' ),
    (001 , 4500 , '16-02-20' ),
    (002 , 3500 , '16-06-11' );
    
CREATE TABLE TITLE (
	WORKER_REF_ID INT , 
    WORKER_TITLE CHAR(25),
    AFFECTED_FROM DATETIME , 
    FOREIGN KEY (WORKER_REF_ID) references WORKER (WORKER_ID) ON DELETE CASCADE
);
        
SELECT * FROM  TITLE;

INSERT INTO TITLE (WORKER_REF_ID , WORKER_TITLE , AFFECTED_FROM)
	VALUES 
		(001 , 'MANAGER' , '2016-02-20 00:00:00'),
        (002 , 'ADMIN' , '2016-02-20 00:00:00'),
        (003 , 'PRESIDENT' , '2016-02-20 00:00:00'),
        (004 , 'HR' , '2016-02-20 00:00:00'),
        (005 , 'EMPLOYEE' , '2016-02-20 00:00:00');
        

SELECT FIRST_NAME AS WORKER_NAME FROM WORKER;

SELECT UPPER(FIRST_NAME) FROM WORKER ;

SELECT distinct DEPERTMENT FROM WORKER;

SELECT SUBSTRING(FIRST_NAME , 1 , 3 ) FROM WORKER ;

SELECT INSTR(FIRST_NAME , 'A') AS POS FROM WORKER WHERE FIRST_NAME = 'TANMAY';

SELECT RTRIM(FIRST_NAME) FROM WORKER ;
SELECT LTRIM(FIRST_NAME) FROM WORKER ;

SELECT DISTINCT DEPERTMENT , LENGTH(DEPERTMENT) FROM WORKER;

-- //print the first name from worker table after replacing 'a' with "A" . 
SELECT REPLACE(FIRST_NAME , 'A' , 'a') FROM WORKER ;

-- print the first name and last name from woker table into a single comumn complete name 
SELECT CONCAT(FIRST_NAME , ' ' , LAST_NAME) AS FULL_NAME FROM WORKER ;

-- 11 print all worker details from the worker table order by first name ascending . 
SELECT * FROM WORKER ORDER BY FIRST_NAME desc ; 

-- 12 print all the worker details from the worker table order by first name ascending and department descending . 
SELECT * FROM WORKER ORDER BY FIRST_NAME , DEPERTMENT desc ;

-- 13 print details fro workers wiht the first name as "anshul" and"tanmay" from worker table . 
SELECT * FROM  WORKER WHERE FIRST_NAME  IN ('ANSHUL' , 'TANMAY');

SELECT * FROM  WORKER WHERE FIRST_NAME  NOT IN ('ANSHUL' , 'TANMAY');

INSERT INTO WORKER (WORKER_ID , FIRST_NAME , LAST_NAME , SALARY , JOINING_DATE , DEPERTMENT)
	VALUES
		(007 , 'JATIN' , 'AGRAWAL' , 5000 , '2014-02-20 09:00:00'  , 'ADMINISTRATION');
        
-- 15 print details of workers with department name as "admin*"
SELECT * FROM WORKER WHERE DEPERTMENT LIKE 'ADMIN%';

-- 16 print details of workers whose first name contains "a" . 
SELECT * FROM WORKER WHERE FIRST_NAME LIKE '%A%';

-- 17 print details of the workers whose first name ends with 'a' 
SELECT * FROM WORKER WHERE FIRST_NAME LIKE '%A';

-- 18 print detials of the workers whose first name ends with 'y' and contains six alphabets . 
SELECT * FROM WORKER WHERE FIRST_NAME LIKE '_____Y';
-- 19 print detials of the wokers whose salary lies between  1000000 and 2000000 . 
SELECT * FROM WORKER WHERE SALARY BETWEEN 1000000 AND 2000000;
select * from worker;

-- 20 print detils of the worker who have joined in feb 2014 
SELECT * FROM WORKER WHERE YEAR(JOINING_DATE) = 2014 AND MONTH(JOINING_DATE) = 02;

-- aggregation 
-- 21 fetch the count of employees working in the department 'admin'  . 
SELECT DEPERTMENT , COUNT(*) FROM WORKER WHERE DEPERTMENT = 'ADMIN' ; 
SELECT DEPERTMENT , COUNT(DEPERTMENT) FROM WORKER WHERE DEPERTMENT = 'ADMIN' ; 

-- 22 fetch worker fuull names with salaries >= 50000 and <= 100000 ; 
SELECT concat(FIRST_NAME , ' ' , LAST_NAME) AS FULL_NAME , salary  FROM WORKER WHERE SALARY BETWEEN 500000 AND 1000000;

-- group by use 
-- 23 fetch the number of workers for each department in the descending order . 
SELECT DEPERTMENT , COUNT(worker_id) as number_of_worker FROM WORKER GROUP BY DEPERTMENT ORDER BY COUNT(DEPERTMENT) DESC;

-- 24 print details of workers who are also manager . 
-- inner join returns only the common rows from both the table according to the common attribute .
-- Returns only matching rows between both tables.
-- Rows with no match are excluded.
SELECT * FROM WORKER AS W INNER JOIN TITLE AS T ON W.WORKER_ID = T.WORKER_REF_ID WHERE T.WORKER_TITLE = 'MANAGER';

select * from worker ;
select * from title ; 
SELECT W.* FROM WORKER AS W INNER JOIN TITLE AS T ON W.WORKER_ID = T.WORKER_REF_ID ;



INSERT INTO WORKER (WORKER_ID , FIRST_NAME , LAST_NAME , SALARY , JOINING_DATE , DEPERTMENT ) 
	VALUES (007 , 'hansika' , 'choudhary' , 1000000 , '14-02-20 09.00.00' , 'HR'),
		(008 , 'tarun' , 'jaat' , 90000 , '14-02-20 09.00.00' , 'ADMIN');
		
INSERT INTO TITLE (WORKER_REF_ID , WORKER_TITLE , AFFECTED_FROM)
	VALUES 
		(006, 'MANAGER' , '2016-02-20 00:00:00'),
        (007 , 'HR' , '2016-02-20 00:00:00');

-- 25 fetch number of same titles in the org of different types . 
select * from title ; 
SELECT WORKER_TITLE , COUNT(WORKER_TITLE) FROM TITLE GROUP BY (WORKER_TITLE) HAVING COUNT(WORKER_TITLE) > 1;

-- 26 show only odd rows from the table . 
select * from worker where MOD (worker_id , 2 ) != 0 ; -- we can use mod as the id is auto generated . 
-- <> this also behaves as not signal

-- 28 query to clone the table 
create table worker_clone LIKE WORKER ; 
insert into worker_clone select * from worker ; 

select * from worker_clone;
--  29 fetch intersecting records of 2 tables . 
-- intersection using joins 
select worker.* from worker inner join worker_clone using(worker_id) ; 
select * from worker inner join worker_clone using(worker_id) ; 

-- 30 show the records from one table that another table does not have . 
-- minus operation
select worker.* 
from worker 
left join worker_clone using(worker_id) 
where  worker_clone.worker_id is NULL ; -- this is essential for minus operation . 
-- their is nothing extra in worker table as that in worker_clone -> everything is minus 

-- 31 show the current date and time . 
-- dual table 
select curdate();
select now();
-- 32 show top n records of a table order by decending salary --- use of LIMIT
select * from worker order by salary desc limit 5 ; 

-- 33 DETERMINe THE NTH highest salary from a table . 
-- limit or subqueries . 

select * from worker order by salary desc limit 4,1; -- limit n-1(for nth preson )  , 1 (number of rows required) 

-- without using limit keyword 
-- corelated sub queries 
select * from worker ; 
select *
from worker as w1 
where 1 = ( -- 1st heghest salary 
	select  count(distinct(w2.salary)) 
    from worker as w2 
    where w2.salary >= w1.salary 
);
-- 35 fetch the list of employees with the same salary . 
select * from worker;
select * from worker where count(salary) > 1 ;
select distinct salary , count(salary)   from worker group by salary ;

select salary , group_concat(first_name , " " , last_name , " "  ) as full_name 
from worker 
group by salary 
having count(*) >1 ; 

select w1.* from worker  w1 , worker w2 where w1.salary = w2.salary and w1.worker_id != w2.worker_id ; 

-- 36 second highest salary from the table . using sub query 
select max(salary) from worker
where salary not in (select max(salary) from worker  ) ;

 -- 3rd hightest salary . 
SELECT MAX(salary) 
FROM worker
WHERE salary NOT IN (
    SELECT MAX(salary) 
    FROM worker
    WHERE salary NOT IN (
        SELECT MAX(salary) 
        FROM worker
    )
) 
AND salary NOT IN (
    SELECT MAX(salary) 
    FROM worker
);

-- 3rd highest salary using window function. 
SELECT  salary
FROM (
    SELECT salary, 
				DENSE_RANK() OVER (ORDER BY salary DESC) AS rnk
    FROM worker
) t
WHERE rnk = 3;


select * from worker order by(salary) desc;

-- 37 show one row twice in results from the table . 
select * from worker
union all
select * from worker order by worker_id ; 

-- 38 list worker_id who does not get bonus 
select first_name ,  worker_id from worker 
where worker_id not in (select worker_ref_id from bonus);

-- 39 fetch the first 50 % records from a table. 
select * from worker where worker_id < (select count(worker_id)/2 from worker) ; 

-- 40 fetch department that has less then 4 people in it
select DEPERTMENT , count(DEPERTMENT) as depCount from worker group by DEPERTMENT having depCount < 4; 

-- 41 show all depertents along with the number of people in there . 
select * from worker ;
select depertment , count(depertment) as number_of_people from worker group by depertment ;

-- 42 show the last record from the table .
-- use the worker_id 
select worker_id from worker as w1 where (w1.worker_id = max(worker_id));
select * from worker where worker_id = (select max(worker_id) from worker);

-- 43 fetch the 1st row of the table . 
select * from worker where worker_id = 1 ; 
select * from worker where worker_id = (select min(worker_id) from worker);

-- 44 fetch the last 5 records fromt the table . 
(select * from worker order by worker_id desc limit 5) order by worker_id;

-- 45 print the name of employees having the hightes salary in each department . 
select * from worker order by salary desc;
select depertment, count(depertment) from worker group by depertment ;

select w.depertment , w.first_name , w.salary 
from (select   max(salary) as max_salary , depertment  from worker group by depertment) as temp
inner join worker w on temp.depertment = w.depertment and temp.max_salary = w.salary ; 
 
-- 46 fetch three max salaries from a table . 
select max(salary) as maxSalary from worker group by salary order by salary desc limit 3; 

-- using corelated sub queries . 
select distinct salary from worker w1 
where 3 >= (select count(distinct salary) from worker w2 where w1.salary <= w2.salary) order by w1.salary desc ; 

-- 47 fetch three min salaries from a table. 
select distinct salary from worker w1 
where 3 >= (select count(distinct salary) from worker w2 where w1.salary >= w2.salary) order by w1.salary ;


-- 48 fetch depertment along with the total salaries paid for each of them . 

