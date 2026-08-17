-- =====================================================
-- 3. FACULTY TABLE
-- =====================================================

CREATE TABLE faculty (
    faculty_id NUMBER PRIMARY KEY,
    faculty_name VARCHAR2(50),
    salary NUMBER,
    designation VARCHAR2(30),
    dept_id NUMBER,
    FOREIGN KEY (dept_id) REFERENCES department(dept_id)
);

-- DATA

INSERT INTO faculty VALUES (201, 'Dr. Sharma', 75000, 'Professor', 10);
INSERT INTO faculty VALUES (202, 'Dr. Mehta', 65000, 'Associate Professor', 20);
INSERT INTO faculty VALUES (203, 'Dr. Rao', 70000, 'Professor', 30);
INSERT INTO faculty VALUES (204, 'Dr. Kumar', 60000, 'Assistant Professor', 40);
INSERT INTO faculty VALUES (205, 'Dr. Singh', 62000, 'Associate Professor', 50);
INSERT INTO faculty VALUES (206, 'Dr. Verma', 58000, 'Assistant Professor', 10);

COMMIT;
