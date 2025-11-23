SET SERVEROUTPUT ON;

ACCEPT in_date CHAR PROMPT 'Введіть дату (YYYY-MM-DD): '

DECLARE
    v_str   VARCHAR2(10) := '&in_date'; 
    v_date  DATE;
    v_diff  PLS_INTEGER;
BEGIN

    IF LENGTH(v_str) != 10
       OR SUBSTR(v_str, 5, 1) != '-'
       OR SUBSTR(v_str, 8, 1) != '-'
       OR NOT REGEXP_LIKE(v_str, '^[0-9]{4}-[0-9]{2}-[0-9]{2}$')
    THEN
        DBMS_OUTPUT.PUT_LINE('Помилка: некоректний формат дати. Використовуйте YYYY-MM-DD');
        RETURN;
    END IF;


    BEGIN
        v_date := TO_DATE(v_str, 'YYYY-MM-DD');
    EXCEPTION
        WHEN OTHERS THEN
            DBMS_OUTPUT.PUT_LINE('Помилка: така дата не існує (перевірка СУБД).');
            RETURN;
    END;


    SELECT TRUNC(v_date) - TRUNC(SYSDATE)
    INTO v_diff
    FROM dual;

    IF v_diff = 0 THEN
        DBMS_OUTPUT.PUT_LINE('Дата є поточною');
    ELSIF v_diff < 0 THEN
        DBMS_OUTPUT.PUT_LINE('Дата у минулому за ' || -v_diff || ' днів від поточної дати');
    ELSE
        DBMS_OUTPUT.PUT_LINE('Дата у майбутньому через ' || v_diff || ' днів від поточної дати');
    END IF;
END;
/
