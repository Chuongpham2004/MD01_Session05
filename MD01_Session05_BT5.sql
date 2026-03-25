create table students(
    student_id serial primary key,
    full_name varchar(100),
    major varchar(50)
);
create table course(
    course_id serial primary key,
    course_name varchar(100),
    credit int
);
create table enrollments(
    student_id int,
    foreign key(student_id) references students(student_id),
    course_id int,
    foreign key(course_id) references course(course_id),
    score numeric(5,2)
);

INSERT INTO students (full_name, major) VALUES
                                            ('Nguyễn Văn An', 'Software Engineering'),
                                            ('Trần Thị Bình', 'Data Science'),
                                            ('Lê Văn Cường', 'Information Technology'),
                                            ('Phạm Minh Đức', 'Software Engineering'),
                                            ('Hoàng Thu Hà', 'Cyber Security');
INSERT INTO course (course_name, credit) VALUES
                                              ('Cấu trúc dữ liệu và Giải thuật', 3),
                                              ('Cơ sở dữ liệu', 3),
                                              ('Lập trình Java', 4),
                                              ('Mạng máy tính', 3),
                                              ('Phát triển ứng dụng Web', 4);
INSERT INTO enrollments (student_id, course_id, score) VALUES
                                                           (1, 1, 8.50), -- An học Cấu trúc dữ liệu
                                                           (1, 2, 9.00), -- An học Cơ sở dữ liệu
                                                           (2, 2, 7.50), -- Bình học Cơ sở dữ liệu
                                                           (3, 3, 6.00), -- Cường học Java
                                                           (4, 1, 9.50), -- Đức học Cấu trúc dữ liệu
                                                           (5, 5, 8.00); -- Hà học Web
--1
select s.full_name,s.major, c.course_name as monhoc, e.score as diem
from students s
join enrollments e on s.student_id = e.student_id
join course c on e.course_id = c.course_id;
--2
select s.full_name, avg(e.score) as diem_tb, max(e.score) as diem_cao_nhat, min(e.score) as diem_thap_nhat
from students s
join enrollments e on s.student_id = e.student_id
group by s.student_id;
--3
select s.major as nganh
from students s
join enrollments e on s.student_id = e.student_id
group by s.major
having avg(e.score) > 7.5;
--4
select s.full_name,s.major, c.course_name as monhoc, c.credit as tinchi, e.score as diem
from students s
join enrollments e on s.student_id = e.student_id
join course c on e.course_id = c.course_id;
--5
select s.full_name,avg(e.score) as diem_tb
from students s
join enrollments e on s.student_id = e.student_id
GROUP BY s.full_name
having avg(e.score) >
(select avg(e.score) from enrollments e);
--6
select s.full_name, e.score as diem
from students s
join enrollments e on s.student_id = e.student_id
where e.score >= 9
union
select s.full_name,e.score as diem
from students s
join enrollments e on s.student_id = e.student_id;



