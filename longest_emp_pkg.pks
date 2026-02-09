CREATE OR REPLACE PACKAGE longest_emp_pkg AS

    PROCEDURE insert_longest_name;

    FUNCTION row_count_fn(p_table_name VARCHAR2)
        RETURN NUMBER;

END longest_emp_pkg;
/
