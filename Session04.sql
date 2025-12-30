drop database if exists session04;
create database session04;
use session04;

create table student (
    student_id varchar(10) primary key,
    full_name varchar(100) not null,
    birth_date date,
    email varchar(100) unique not null
);

create table teacher (
    teacher_id varchar(10) primary key,
    full_name varchar(100) not null,
    email varchar(100) unique not null
);

create table course (
    course_id varchar(10) primary key,
    title varchar(200) not null,
    description text,
    sessions int check (sessions > 0),
    teacher_id varchar(10) not null,
    foreign key (teacher_id) references teacher(teacher_id)
);

create table enrollment (
    student_id varchar(10),
    course_id varchar(10),
    enrollment_date date not null default (current_date),
    primary key (student_id, course_id),
    foreign key (student_id) references student(student_id),
    foreign key (course_id) references course(course_id)
);

create table score (
    student_id varchar(10),
    course_id varchar(10),
	midterm_score float check (midterm_score >= 0 and midterm_score <= 10),
    final_score float check (final_score >= 0 and final_score <= 10),
    primary key (student_id, course_id),
    foreign key (student_id) references student(student_id),
    foreign key (course_id) references course(course_id)
);

insert into teacher (teacher_id, full_name, email) values
('t001', 'nguyễn văn a', 'nva@example.com'),
('t002', 'trần thị b', 'ttb@example.com');

insert into student (student_id, full_name, birth_date, email) values
('sv001', 'lê văn c', '2000-05-15', 'lvc@student.com'),
('sv002', 'phạm thị d', '2001-08-20', 'ptd@student.com'),
('sv003', 'hoàng văn e', '1999-12-10', 'hve@student.com');

insert into course (course_id, title, description, sessions, teacher_id) values
('c001', 'lập trình java', 'khóa học cơ bản về java', 30, 't001'),
('c002', 'cơ sở dữ liệu', 'học sql và thiết kế csdl', 25, 't001'),
('c003', 'machine learning', 'nhập môn học máy', 40, 't002');

insert into enrollment (student_id, course_id, enrollment_date) values
('sv001', 'c001', '2025-01-10'),
('sv001', 'c002', '2025-01-11'),
('sv002', 'c001', '2025-01-10'),
('sv002', 'c003', '2025-01-12'),
('sv003', 'c002', '2025-01-13');

insert into score (student_id, course_id, midterm_score, final_score) values
('sv001', 'c001', 8.5, 9.0),
('sv001', 'c002', 7.0, 8.5),
('sv002', 'c001', 6.5, 7.0),
('sv003', 'c002', 9.0, 9.5);