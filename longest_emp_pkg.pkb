CREATE OR REPLACE PACKAGE BODY longest_emp_pkg AS

    PROCEDURE insert_longest_name IS
    BEGIN
        INSERT INTO LONGEST_NAME_EMP
        SELECT first_name,
               last_name,
               'UNKNOWN'
        FROM EMPLOYEES_COPY
        WHERE LENGTH(first_name || last_name) =
              (SELECT MAX(LENGTH(first_name || last_name))
               FROM EMPLOYEES_COPY);
    END insert_longest_name;


    FUNCTION row_count_fn(p_table_name VARCHAR2)
        RETURN NUMBER
    IS
        v_count NUMBER;
    BEGIN
        EXECUTE IMMEDIATE
            'SELECT COUNT(*) FROM ' || p_table_name
            INTO v_count;

        RETURN v_count;
    END row_count_fn;

END longest_emp_pkg;
/
