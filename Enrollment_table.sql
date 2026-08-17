-- =====================================================
-- 5. ENROLLMENT TABLE
-- =====================================================

CREATE TABLE enrollment (
    enrollment_id NUMBER PRIMARY KEY,
    student_id NUMBER,
    course_id NUMBER,
    marks NUMBER,
    grade VARCHAR2(5),
    FOREIGN KEY (student_id) REFERENCES student(student_id),
    FOREIGN KEY (course_id) REFERENCES course(course_id)
);

-- DATA

INSERT INTO enrollment VALUES (401, 101, 301, 85, 'A');
INSERT INTO enrollment VALUES (402, 101, 302, 78, 'B');
INSERT INTO enrollment VALUES (403, 101, 304, 92, 'A');

INSERT INTO enrollment VALUES (404, 102, 303, 88, 'A');
INSERT INTO enrollment VALUES (405, 102, 308, 79, 'B');

INSERT INTO enrollment VALUES (406, 103, 301, 95, 'A');
INSERT INTO enrollment VALUES (407, 103, 304, 89, 'A');

INSERT INTO enrollment VALUES (408, 104, 305, 76, 'B');

INSERT INTO enrollment VALUES (409, 105, 303, 67, 'C');
INSERT INTO enrollment VALUES (410, 105, 308, 72, 'B');

INSERT INTO enrollment VALUES (411, 106, 301, 91, 'A');
INSERT INTO enrollment VALUES (412, 106, 302, 87, 'A');

INSERT INTO enrollment VALUES (413, 107, 306, 82, 'A');

INSERT INTO enrollment VALUES (414, 108, 305, 90, 'A');

INSERT INTO enrollment VALUES (415, 109, 307, 74, 'B');

INSERT INTO enrollment VALUES (416, 110, 301, 96, 'A');
INSERT INTO enrollment VALUES (417, 110, 302, 93, 'A');

INSERT INTO enrollment VALUES (418, 111, 306, 68, 'C');

INSERT INTO enrollment VALUES (419, 112, 303, 84, 'A');
INSERT INTO enrollment VALUES (420, 112, 308, 86, 'A');

COMMIT;
