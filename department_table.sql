-- =====================================================
-- 1. DEPARTMENT TABLE
-- =====================================================

CREATE TABLE department (
    dept_id NUMBER PRIMARY KEY,
    dept_name VARCHAR2(50),
    location VARCHAR2(50)
);

-- DATA

INSERT INTO department VALUES (10, 'Computer Science', 'Block A');
INSERT INTO department VALUES (20, 'Information Science', 'Block B');
INSERT INTO department VALUES (30, 'Electronics', 'Block C');
INSERT INTO department VALUES (40, 'Mechanical', 'Block D');
INSERT INTO department VALUES (50, 'Civil', 'Block E');

COMMIT;
