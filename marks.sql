CREATE TABLE Marks(
Student_id INT,
Subject_code VARCHAR(10),
Marks INT,
PRIMARY KEY(Student_id, Subject_code),
FOREIGN KEY(Student_id) REFERENCES Student(Student_id),
FOREIGN KEY(Subject_code) REFERENCES Subject(Subject_code)
);
INSERT INTO Marks
VALUES
(101,"CS101",88),
(101,"CS102",76),
(101,"CS103",85),
(102,"CS101",90),
(102,"CS102",67),
(103,"CS101",45),
(103,"CS103",78),
(104,"CS101",55),
(104,"CS104",92),
(105,"CS102",80),
(105,"CS104",89);
