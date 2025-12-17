show databases;
use world;
show tables;
select * from country;
select * from country where continent='Asia';
select name,continent,region from country where region not in ('southern europe');
select name,continent,population,population+(population*10)/100 from country;
select * from country where lifeexpectancy = 75.1 or lifeexpectancy=77.8 or lifeexpectancy= 63.7 ;
select name,population,region from country where population not between 5000 and 300000;
-- % special character/wildcard caracter
select * from country where name like 'An%';
select * from country where name like '%A';
select * from country where name like '%r%';
select * from country where name not like 'An%';
-- _ (underscore) only one character
select * from country where name like '____';
-- ans 1
select name, continent from country where continent like 'n%';
-- ans 2
select name, continent from country where name like '%p_';
-- ans 3
select name, continent from country where continent like '%____%';
-- ans 4
select name, continent, region from country where region like '_a%' '%a_' ;
select lifeexpectancy, round(lifeexpectancy) from country;
select 68.76, round(68.76,1);
-- truncate , mod, ceil, floor
select now(),adddate(now(),2),adddate(now(),interval 2 month);
Select now(),extract(week from now());
-- date_format = extract date with string
select date_format(now(),'year is %Y');
select date_format(now(),'year is %y');
select date_format(now(),'year is %M');
select distinct continent from country;
select distinct continent, region from country; -- distinct for combined coloum
-- aggregate function - multiline function - to apply some calculation set of row
-- count (col) = only data present will be counted
select count(indepyear) from country;
select count(*) from country;
select count(population),sum(population),avg(population),max(population),min(population) from country;
select count(continent),count(distinct(continent)) from country;
select count(name), count(region),Indepyear from country where Indepyear between 1947 and 1998;
select * from country;
select count(name), count(distinct(region)),sum(population),max(lifeExpectancy),sum(capital) from country 
where name like 'A%'or name like 'D%';
-- group by - to collect similar values in group)
select continent, count(name) from country group by continent;
select indepyear,count(name),sum(population) from country group by indepyear;
-- where me wo hi data filter hoga jo physical data me available hai
select continent, count(name) from country group by continent having count(name)>30;
select Indepyear, count(name) from country group by Indepyear;
select Governmentform, count(name) from country group by Governmentform having count(name)>20;
select * from country;
select Governmentform, count(name) from country where capital>30 group by Governmentform;
select continent, count(name),count(region),sum(population) from country where lifeexpectancy>38 group by continent having sum(population)>300000;
show databases;
use sakila;
show tables;
select * from payment;
select customer_id,sum(amount) from payment where amount>3 group by customer_id;
select customer_id,count(amount) from payment where month(payment_date)=5 group by customer_id;
-- find out the max amount of transaction the avg transac amount and the total transaction amount done through each staff
select staff_id,max(amount),avg(amount),sum(amount) from payment where customer_id %2=0 group by staff_id;
-- get the amount and the total transaction done for each amount oonly for the payment done through the staff id 1 and total no. transaction
-- should br > 30
select amount,count(amount) from payment where staff_id=1 group by amount having count(amount)>30;
-- find out the no. of customer serves along with avg amunt and the total amount spend in each month for staff_id 1 or 2 
select month(payment_date), count(customer_id),avg(amount),sum(amount) from payment where staff_id=1 or staff_id=2 group by month(payment_date);
-- same total transaction for each month of year
select (year(payment_date)),(month(payment_date)),count(customer_id),avg(amount) from payment group by (year(payment_date)),(month(payment_date)) ;
-- we can also use to extract month: extract(month from payment_date)
-- ascending order 
select * from payment order by customer_id,amount;
-- decending order
select * from payment order by amount desc;
