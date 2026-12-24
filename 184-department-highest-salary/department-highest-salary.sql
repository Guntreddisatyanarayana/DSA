# Write your MySQL query statement below
/* Write your PL/SQL query statement below */
with ref as
(
    select e.* ,d.name as d_name,DENSE_RANK() OVER(partition by departmentId order by salary desc)  as emp_Salary
    from Employee e
    join  Department d
    ON e.departmentId=d.id

)
select d_name as Department ,
        name as Employee,
        salary as Salary
         from ref
         where emp_salary=1;

       