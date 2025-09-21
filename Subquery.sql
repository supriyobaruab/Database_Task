-- 1. Display all the employees who are earning more than all the managers.
SELECT ENAME FROM EMP WHERE SAL > ALL(SELECT SAL FROM EMP WHERE JOB = 'MANAGER');
-- 2. Display all the employees who are earning more than any of the managers.
SELECT ENAME FROM EMP WHERE SAL > ANY(SELECT SAL FROM EMP WHERE JOB = 'MANAGER');
-- 3. Select employee number, job & salaries of all the Analysts who are earning more than any of the managers.
SELECT EMPNO,JOB,SAL FROM EMP WHERE SAL > ANY (SELECT SAL FROM EMP WHERE JOB = 'MANAGER') AND JOB = 'ANALYST';
-- 4. Select all the employees who work in DALLAS.
SELECT ENAME FROM EMP WHERE DEPTNO IN (SELECT DEPTNO FROM DEPT WHERE LOC = 'DALLAS');
-- 5. Select department name & location of all the employees working for CLARK.
SELECT DNAME,LOC FROM DEPT WHERE DEPTNO IN (SELECT DEPTNO FROM EMP WHERE MGR IN(SELECT EMPNO FROM EMP WHERE ENAME = 'CLARK'));
-- 6. Select all the departmental information for all the managers
SELECT DNAME,LOC,DEPTNO FROM DEPT WHERE DEPTNO IN (SELECT DEPTNO FROM EMP WHERE JOB = 'MANAGER');
-- 7. Display the first maximum salary.
SELECT MAX(SAL) FROM EMP;
-- 8. Display the second maximum salary.
SELECT MAX(SAL) FROM EMP WHERE SAL < (SELECT MAX(SAL) FROM EMP);
-- 9. Display the third maximum salary.
SELECT MAX(SAL) FROM EMP WHERE SAL < (SELECT MAX(SAL) FROM EMP WHERE SAL < (SELECT MAX(SAL) FROM EMP));
-- 10. Display all the managers & clerks who work in Accounts and Marketing departments.
SELECT ENAME,JOB FROM EMP WHERE DEPTNO IN (SELECT DEPTNO FROM DEPT WHERE DNAME IN('MARKETING','ACCOUNTING')) AND JOB IN('MANAGER','CLERK');
-- 11. Display all the salesmen who are not located at DALLAS.
SELECT ENAME FROM EMP WHERE DEPTNO IN (SELECT DEPTNO FROM DEPT WHERE LOC <> 'DALLAS') AND JOB = 'SALESMAN';
-- 12. Get all the employees who work in the same departments as of SCOTT.
SELECT ENAME FROM EMP WHERE DEPTNO IN (SELECT DEPTNO FROM EMP WHERE ENAME = 'SCOTT');
-- 13. Select all the employees who are earning same as SMITH.
SELECT ENAME,SAL FROM EMP WHERE SAL IN (SELECT SAL FROM EMP WHERE ENAME ='SCOTT');
-- 14. Display all the employees who are getting some commission in marketing department where the employees have joined only on weekdays.
SELECT ENAME FROM EMP WHERE DEPTNO IN (SELECT DEPTNO FROM DEPT WHERE DNAME = 'SALES') AND COMM IS NOT NULL AND TO_CHAR(HIREDATE,'DY') NOT IN ('FRI','SAT');
-- 15. Display all the employees who are getting more than the average salaries of all the employees.
SELECT ENAME FROM EMP WHERE SAL > (SELECT AVG(SAL) FROM EMP);