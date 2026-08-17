-- =====================================================
-- 2. STUDENT TABLE
-- =====================================================

CREATE TABLE student (
    student_id NUMBER PRIMARY KEY,
    student_name VARCHAR2(50),
    age NUMBER,
    gender VARCHAR2(10),
    city VARCHAR2(30),
    dept_id NUMBER,
    FOREIGN KEY (dept_id) REFERENCES department(dept_id)
);

-- DATA

INSERT INTO student VALUES (101, 'Rahul', 20, 'Male', 'Bangalore', 10);
INSERT INTO student VALUES (102, 'Priya', 21, 'Female', 'Mumbai', 20);
INSERT INTO student VALUES (103, 'Amit', 19, 'Male', 'Delhi', 10);
INSERT INTO student VALUES (104, 'Sneha', 22, 'Female', 'Bangalore', 30);
INSERT INTO student VALUES (105, 'Karan', 20, 'Male', 'Chennai', 20);
INSERT INTO student VALUES (106, 'Anjali', 21, 'Female', 'Pune', 10);
INSERT INTO student VALUES (107, 'Rohit', 22, 'Male', 'Hyderabad', 40);
INSERT INTO student VALUES (108, 'Neha', 20, 'Female', 'Bangalore', 30);
INSERT INTO student VALUES (109, 'Arjun', 21, 'Male', 'Delhi', 50);
INSERT INTO student VALUES (110, 'Pooja', 19, 'Female', 'Mumbai', 10);
INSERT INTO student VALUES (111, 'Vikas', 22, 'Male', 'Pune', 40);
INSERT INTO student VALUES (112, 'Kavya', 20, 'Female', 'Chennai', 20);

COMMIT;
