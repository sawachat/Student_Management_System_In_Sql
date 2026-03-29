create database sms_db;
use sms_db;
create table student(
sid char(4) primary key,
sname varchar(20),
sdob date,
scity varchar(20),
squal varchar(20),
semail varchar(20),
sphone varchar(20)
);
create table course(
courseid char(4) primary key,
coursename varchar(20),
coursecategory varchar(20),
coursefees decimal(10,2),
courseduration int
);

create Table enrollment(
batchid char(4),
sid char(4),
edate date,
primary key(batchid,sid),
foreign key(sid) references student(sid),
foreign key(batchid) references batch(batchid)
);

-- student -->enrollment(batch) -->course

SELECT sid, sname, sdob, scity, squal, semail, sphone
FROM sms_db.student
LIMIT 1000;

-- select all tables
use sms_db;
select * from course;
select * from batch;
select * from student;
select * from enrollment;

select sname from student where squal= 'undergraduate' and sname like 's%' and length(sname) between 5 and 20 
order by sname;

SELECT sname
FROM student
WHERE TIMESTAMPDIFF(YEAR, sdob, CURDATE()) >= 60
LIMIT 1000;

select sname from student where sdob> '1980-06-01';

SELECT sname, sphone
FROM student
WHERE sphone LIKE '0%' 
   OR CHAR_LENGTH(sphone) < 11
   OR sphone IS NULL
ORDER BY sname
LIMIT 1000;

select count(sname)  from student where semail not like "%@a%.com" or semail is null;
select sname, semail from student where semail like "%gmail%";
select sname, semail from student where semail like "%@gmail";
select squal,count(sid) as totalstudents from student group by squal;

SELECT MONTHNAME(sdob) AS month, COUNT(sid) AS student_count
FROM student
GROUP BY MONTH(sdob), MONTHNAME(sdob)
ORDER BY MONTH(sdob)
LIMIT 1000;

select sname from student where year(sdob)%4 =0 or year(sdob)%400 =0 and year(sdob)%100!=0;

select sname,scity, case 
when scity= 'kolkata' then 'Home student'
when scity!= 'kolkata' then 'Distance student' end as Remarks from student;

SELECT b.batchid,
       c.coursename,
       b.bsdate,
       DATE_ADD(b.bsdate, INTERVAL c.courseduration DAY) AS batchenddate
FROM batch b
JOIN course c ON b.courseid = c.courseid
LIMIT 1000;

select * from batch;

SELECT batch.batchid,
       DATE_ADD(batch.batchid, INTERVAL course.courseduration DAY) AS batch_end_date
FROM batch
JOIN course ON batch.courseid = course.courseid
HAVING DATEDIFF(batch_end_date, batch.batchid) <= 10
LIMIT 1000;

select batch.batchid from batch, batch a,batch b where a.bsdate=b.bsdate and a.bstrength =b.bstrength and 
a.batchid!= b.batchid group by batch.batchid;

select * from enrollment;

SELECT DISTINCT student.sname
FROM student
JOIN enrollment ON student.sid = enrollment.sid
JOIN batch ON enrollment.batchid = batch.batchid
WHERE batch.bsdate < enrollment.edate
LIMIT 1000;

 