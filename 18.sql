select*
from salary;
select*
from jobtitle;
select*
from demographics;

select Dem.EmployeeID, Dem.NameofEmployee, Dem.EmployeeAge, Dem.EmployeeGender, Sal.EmployeeSalary, JobTitle
from demographics as Dem
left join salary AS Sal
on Sal.EmployeeID =  dem.EmployeeID
left join jobtitle as JOB
on Dem.EmployeeID = JOB.EmployeeID;

Create Table `JOINED`
select Dem.EmployeeID, Dem.NameofEmployee, Dem.EmployeeAge, Dem.EmployeeGender, Sal.EmployeeSalary, JobTitle
from demographics as Dem
left join salary AS Sal
on Sal.EmployeeID =  dem.EmployeeID
left join jobtitle as JOB
on Dem.EmployeeID = JOB.EmployeeID;

select*
from joined;