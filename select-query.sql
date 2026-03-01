use quanlysinhvien;

select * from student 
where StudentName like 'h%';

select * from class
where month(StartDate) = 12;

select * from subject
where Credit between 3 and 5;

update student 
set classid = 2
where studentid = 1;
select * from student;

select S.StudentName, Sub.SubName, M.Mark
from Student S
join Mark M on S.StudentID = M.StudentID
join Subject Sub on M.SubID = Sub.SubID
order by M.Mark desc, S.StudentName asc;