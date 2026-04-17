create database elearning; 
use elearning; 

 create table student(
 studentId int auto_increment primary key , 
 fullName varchar(100) not null, 
 DOB date not null, 
 email varchar(50) unique not null
 ); 

 create table teacher (  
 teacherId int auto_increment primary key , 
 teacherName varchar(100) not null, 
 email varchar(50) unique not null
 ); 

 create table course(
 courseId int auto_increment primary key, 
 courseName varchar(100) not null, 
 `description` varchar(50), 
 `session` int check (session > 0)  default 0 , 
 teacherId int, 
 foreign key (teacherId) references teacher(teacherId) 
 ); 

 create table enrollment(
courseId int, 
studentId int, 
RegisDate date default (current_date) ,
foreign key (studentId) references student(studentId) , 
foreign key (courseId) references course(courseId),  
primary key (courseId, studentId) 
 ); 

 create  table score( 
 courseId int, 
 studentId int, 
 foreign key (studentId) references student(studentId) , 
foreign key (courseId) references course(courseId), 
midScore decimal(4,2) check (midScore between 0 and 10 )  , 
finalScore decimal(4,2) check (finalScore between 0 and 10 ), 
unique(courseId, StudentId) 
 );
 
 insert into student (fullName, DOB, email)
 values
 ('Nguyen Van A', '2004-05-22', 'nva@gmail.com'),
 ('Nguyen Thi B', '2006-11-02', 'ntb@gmail.com'),
 ('Tran Vu C', '2009-02-28', 'tvc@gmail.com'),
 ('Pham Van D', '2013-04-12', 'pvd@gmail.com'),
 ('Nguyen Tran E', '2001-12-21', 'nve@gmail.com');
 
 insert into teacher (teacherName, email)
 values
('Dr. Nguyen', 'nguyen@uni.edu'),
('Dr. Tran', 'tran@uni.edu'),
('Dr. Le', 'le@uni.edu'),
('Dr. Pham', 'pham@uni.edu'),
('Dr. Hoang', 'hoang@uni.edu');

insert into course (courseName, `description`, `session`, teacherId)
 values
('Database', 'Learn SQL basics', 30, 1),
('Java Programming', 'Core Java', 40, 2),
('Web Development', 'HTML CSS JS', 35, 3),
('Python', 'Python for beginners', 25, 4),
('Data Science', 'Intro to DS', 45, 5);

insert into Enrollment
values
(1, 1, '2025-01-01'),
(1, 2, '2025-01-02'),
(2, 1, '2025-01-03'),
(3, 3, '2025-01-04'),
(4, 4, '2025-01-05');

insert into score (studentId, courseId, midScore, finalScore)
values
(1, 1, 7.5, 8.0),
(1, 2, 6.5, 7.0),
(2, 1, 8.0, 9.0),
(3, 3, 7.0, 7.5),
(4, 4, 5.5, 6.0);

update student set email = 'newemail@gmail.com'
where studentId = 1;

update course set `description` = 'Advanced SQL course'
where courseId = 1;

update score set finalScore = 8.5
where studentId = 1;

delete from enrollment 
where studentId = 4 and courseId = 4;

delete from score
where studentId = 4 and courseId = 4;

select * from student;

select * from teacher;

select * from course;

select * from enrollment;

select * from score;