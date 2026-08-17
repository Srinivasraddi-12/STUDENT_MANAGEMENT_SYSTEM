-- =====================================================
-- 4. COURSE TABLE
-- =====================================================

CREATE TABLE course (
    course_id NUMBER PRIMARY KEY,
    course_name VARCHAR2(50),
    credits NUMBER,
    dept_id NUMBER,
    faculty_id NUMBER,
    FOREIGN KEY (dept_id) REFERENCES department(dept_id),
    FOREIGN KEY (faculty_id) REFERENCES faculty(faculty_id)
);

-- DATA

INSERT INTO course VALUES (301, 'SQL', 4, 10, 201);
INSERT INTO course VALUES (302, 'Java', 4, 10, 206);
INSERT INTO course VALUES (303, 'Python', 3, 20, 202);
INSERT INTO course VALUES (304, 'Data Structures', 4, 10, 201);
INSERT INTO course VALUES (305, 'Digital Electronics', 4, 30, 203);
INSERT INTO course VALUES (306, 'Thermodynamics', 3, 40, 204);
INSERT INTO course VALUES (307, 'Structural Engineering', 4, 50, 205);
INSERT INTO course VALUES (308, 'Database Management', 4, 20, 202);

COMMIT;
