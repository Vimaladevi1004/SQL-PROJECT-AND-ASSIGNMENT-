                            SQL MODULE END ASSIGNMENT--
                            

-- create the database--

create database e_learning;
use e_learning;

-- create the table creation-- (learners, courses, purchases)

create table learners(
learner_id int primary key,
full_name varchar(50) not null,
country varchar(50)
);
create table courses(
course_id varchar(6) primary key,
category varchar(50),
course_name varchar(70),
unit_price decimal(10,2)
);

create table purchases(
purchase_id varchar(6) primary key,
learner_id int,
course_id varchar(6),
foreign key (learner_id) references learners(learner_id),
foreign key (course_id) references courses(course_id),
quantity int,
purchase_date date
);

select * from learners;
select * from courses;
select * from purchases;

-- Insert values to the table--
-- Learners table value insert--
INSERT INTO learners (learner_id, full_name, country) VALUES
(1000,'Vaishnavi','India'),
(1001,'Vimaladevi','USA'),
(1002,'Parvathi','London'),
(1003,'Sasvi','Singapore'),
(1004,'Agan Aathvik','Scotland'),
(1005,'Saravanan','Indonesia'),
(1006,'Sheela','Srilanka'),
(1007,'Deepa','Pakistan');

-- INSERT VALUES INTO COURSES TABLE--
INSERT INTO courses ( course_id,course_name,category,unit_price ) VALUES
('C001','Data Analyst' , 'IT',45000.00),
('C002','SAP','Logistics',25000.00),
('C003','TNPSC','Govt Exam',10000.00),
('C004','Customer Support','BPO',40000.00),
('C005','IELTS','Soft Skill',30000.00),
('C006','Influencer','Marketing',35000.00);

-- INSERT VALUES INTO PURCHASES TABLE
INSERT INTO purchases ( purchase_id,learner_id,course_id,quantity,purchase_date) VALUES
('P001',1000,'C001',1,'2025-12-22'),
('P002',1000,'C004',1,'2025-12-23'),
('P003',1001,'C004',1,'2025-11-21'),
('P004',1001,'C005',1,'2025-12-20'),
('P005',1002,'C001',1,'2025-12-26'),
('P006',1003,'C002',1,'2025-12-27'),
('P007',1003,'C005',1,'2025-12-18'),
('P008',1004,'C003',1,'2025-11-15'),
('P009',1005,'C005',1,'2025-11-09'),
('P010',1006,'C004',1,'2025-10-10'),
('P011',1007,'C002',1,'2025-11-30'),
('P012',1005,'C001',1,'2025-10-12');

-- Combining Learners, Courses and Purchases tables using joins which includes all columns from the mentioned tables

select l.learner_id,c.course_id, p.purchase_id,l.full_name,c.course_name,l.country,c.category,c.unit_price,p.quantity,p.purchase_date
from purchases as p
left join learners as l
on p.learner_id=l.learner_id  
right join courses as c
on p.course_id=c.course_id order by learner_id asc;

--  Display Highest Total Spent on first 

Select
c.course_name ,
sum(c.unit_price * p.quantity) as Highest_Total_Spent
from courses as c
left Join purchases as p 
on c.course_id = p.course_id
group by c.course_name
order by Highest_Total_Spent desc ;

-- Display each learner’s purchase details (course name, category, quantity, total amount, and purchase date)

select c.course_name,c.category,c.unit_price as Total_amount, p.quantity, p.purchase_date
from courses as c
left join purchases as p
on c.course_id=p.course_id ;

-- ANALYTICAL QUERIES

-- 1. Learners Total Spending along with country

select l.learner_id,l.full_name ,c.course_name,p.quantity,c.unit_price,l.country,
(p.quantity * c.unit_price) as Total_Amount 
from purchases as p
inner join courses as c
on p.course_id=c.course_id
inner join learners as l
on p.learner_id=l.learner_id ;

-- 2.Top 3 Courses Purchased 

select p.course_id,c.course_name,count(p.quantity) as top_purchase_with_counts
 from purchases as p 
 inner join courses as c 
 on p.course_id=c.course_id 
 group by course_id order by top_purchase_with_counts desc ;

-- 3. Show each course category’s total revenue and the number of unique learners who purchased from that category
Select
c.category as course_category,
sum(c.unit_price* p.quantity) as total_revenue,
count(distinct p.purchase_id) as unique_learners
from courses as c
left Join purchases as p 
on c.course_id = p.course_id
group by c.category
order by total_revenue desc;

-- 4. List all learners who have purchased courses from more than one category
select 
p.learner_id,l.full_name,count(c.category)as More_than_one_category
from purchases as p
join learners as l
on l.learner_id = p.learner_id
join courses c 
on c.course_id = p.course_id
group by p.learner_id
having More_than_one_category > 1;

-- 5. Identify courses that have not been purchased at all.
select l.learner_id,c.course_id, p.purchase_id,l.full_name,c.course_name,l.country,c.category,c.unit_price,p.quantity,p.purchase_date
from purchases as p
left join learners as l
on p.learner_id=l.learner_id  
right join courses as c
on p.course_id=c.course_id 
where p.learner_id is null 
order by learner_id;

-- Stored Procedure (create stored procedure to display the particular learner complete information by inputing learner_id respectively)

Delimiter $$
create procedure learner_info (in learner_id int) -- Storing Learner_id Input 
begin
select l.learner_id,c.course_id, p.purchase_id,l.full_name,c.course_name,l.country,c.category,c.unit_price,p.quantity,p.purchase_date
from purchases as p
left join learners as l
on p.learner_id=l.learner_id  
right join courses as c
on p.course_id=c.course_id where l.learner_id=learner_id;
end $$
delimiter $$

call learner_info (1001)  -- Enter the Learner_id in (*example 1001)


