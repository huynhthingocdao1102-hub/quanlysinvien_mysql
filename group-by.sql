use quanlysinhvien;

SELECT Address, COUNT(StudentId) AS 'Số lượng học viên'
FROM Student
GROUP BY Address;

SELECT S.studentId, S.StudentName, avg(Mark)
from student S join Mark M on S.StudentID = M.StudentID
group by S.StudentID, S.StudentName;

SELECT S.StudentId,S.StudentName, AVG(Mark)
FROM Student S join Mark M on S.StudentId = M.StudentId
GROUP BY S.StudentId, S.StudentName;

SELECT S.StudentId,S.StudentName, AVG(Mark)
FROM Student S join Mark M on S.StudentId = M.StudentId
GROUP BY S.StudentId, S.StudentName
HAVING AVG(Mark) > 15;

SELECT S.StudentId, S.StudentName, AVG(Mark)
FROM Student S join Mark M on S.StudentId = M.StudentId
GROUP BY S.StudentId, S.StudentName;

SELECT S.StudentId, S.StudentName, AVG(Mark)
FROM Student S join Mark M on S.StudentId = M.StudentId
GROUP BY S.StudentId, S.StudentName
HAVING AVG(Mark) >= ALL (SELECT AVG(Mark) FROM Mark GROUP BY Mark.StudentId);

SELECT *
FROM Subject
WHERE Credit = (
    SELECT MAX(Credit)
    FROM Subject
);

SELECT *
FROM Subject s
JOIN Mark m ON s.SubID = m.SubID
WHERE m.Mark = (
    SELECT MAX(Mark)
    FROM Mark
);

SELECT st.StudentID,
       st.StudentName,
       AVG(m.Mark) AS AverageMark
FROM Student st
JOIN Mark m ON st.StudentID = m.StudentID
GROUP BY st.StudentID, st.StudentName
ORDER BY AverageMark DESC;