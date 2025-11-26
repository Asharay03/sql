CREATE DATABASE College;
USE College;
CREATE TABLE Student (
    rollno INT PRIMARY KEY,
    name VARCHAR(50),
    marks INT,
    grade VARCHAR(1),
    city VARCHAR(20)
);
INSERT INTO Student (rollno,name,marks,grade,city) VALUES (101,"anil",78,"C","Pune");
INSERT INTO Student (rollno,name,marks,grade,city) VALUES (102,"bhumika",93,"A","Mumbai"),
                                  (103,"chetan",85,"B","Mumbai"),
                                  (104,"dhruv",96,"A","Delhi"),
                                  (105,"emanual",12,"F","Delhi"),
                                  (106,"farah",82,"B","Delhi");
INSERT INTO Student (rollno,name,marks,grade,city) VALUES (108,"bhumik",93,"A","Mumbai");
SELECT * FROM Student;
SELECT DISTINCT name,city FROM Student;                     
SELECT * FROM Student WHERE marks BETWEEN 60 AND 100;    
SELECT * FROM Student WHERE city IN ("Mumbai","Biaora"); 
SELECT * FROM Student WHERE city NOT IN ("Mumbai","Biaora");
SELECT * FROM Student WHERE city NOT IN ("Mumbai","Biaora") LIMIT 3;
SELECT * FROM Student ORDER BY name ASC ;    
SELECT * FROM Student WHERE city NOT IN ("Mumbai","Biaora") ORDER BY name DESC LIMIT 3 ;     
select city ,avg(marks)
from Student 
group by city
order by city ASC;  
select grade,count(name)
from student 
group by grade;
SELECT DISTINCT city,grade FROM Student order by city,grade desc;
SELECT DISTINCT name FROM Student WHERE name LIKE "%";
SELECT * FROM Student;
		