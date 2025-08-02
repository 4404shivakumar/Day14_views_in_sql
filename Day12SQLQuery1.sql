create database collegeDB
use collegeDB;

-- creating tables Student,Instructor,Course,enrollment
create table Student(
studentid int primary key,
FullName varchar(20) Not null,
Email varchar(20) Unique Not null,
Age int check(Age>=18)
);

select * from student;

create table Instructor(
InstructorID int primary key,
FullName varchar(30),
Email varchar(20) unique
);

create table Course(
CourseId int primary key,
CourseName varchar(30),
InstructorID int,
Foreign key (InstructorID) references Instructor(InstructorID)
);

create table Enrollment(
EnrollmentId int Primary key,
StudentId int ,
CourseID int,
Enrollment Date Default getdate()
Foreign key( StudentId) references Student(StudentId),
Foreign key( CourseId) references Course(CourseId)
);

-- Inserting into above tables
Insert into Instructor values(1,'Dr. Smith','smith@gmail.comm');
Insert into Instructor values(2,'Prof. Rajesh','rajesh@gmail.com');

-- Inserting into course table

insert into Course values(101, 'Data Science', 1);
insert into Course values(102, 'DotNet fsd with azure cloud', 2);

-- Inserting into student table

insert into Student values(1,'Rohit', 'Rohit@academic.ak',17); -- not mark as age is less than 18
insert into Student values(1,'Rohit', 'Rohit@academic.ak',19);
insert into Student values(2,'Rohit', 'Rohit@academic.ak',19); -- will not accept as email is not unique
insert into Student values(2,'bob',   'Bob@academic.ak',19);




/*
1.Which students are enrolled in which courses.
2.Who is teaching each course ?
3.There should be rules like minimum student age, unique email IDs.
4. Allow only authorized users to make changes or view specific data.
5. Procedure to get student info by ID
*/


