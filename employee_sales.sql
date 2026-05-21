 select * from employee_sales



 ----Q1. ROW_NUMBER: Assign a unique rank to each employee based on their sales_amount within each department for each sale_month. 
 -----Who ranked #1 in each department each month?


 select 
      emp_Id,
	  emp_name,
	  department,
	  sales_amount,
	  sale_month,
	  Rank() OVER (
	  partition by department,sale_month
 order by sales_amount ASC) as sales_rank
 from employee_sales;


 ---Q2. RANK & DENSE_RANK Two employees in the same department have the same sales_amount. 
 ---Show the difference between RANK() and DENSE_RANK() when ranking by sales_amount within each departme


	 select 
	   emp_Id,
	   emp_name,
	   department,
	   sales_amount,
	   sale_month,
	   Rank() over (partition by department 
	   order by sales_amount desc) as rank_r, 
	   
	   Dense_rank() over (partition by department
	   order by sales_amount) as rank_d
	 from employee_sales;



 ----Q4. SUM Calculate the running total of sales_amount for each employee month 
 --------by month ordered by sale_month. Also show the total department sales alongside each row.

 select
  emp_id,
  emp_name,
  department,
  sales_amount,
  sale_month,

  ---Running total for each department 
  sum(sales_amount)over(
  partition by emp_id
  order by  sale_month
  ) as running_total,

--- Total department  sales
  sum(sales_amount) over (
    partition by department
  ) as  department_total_sales
  from employee_sales;



  ---Q5. AVG: Find the average sales per department and show 
  -----how much each employee's monthly sales deviates from their department average.

  select 
  emp_id,
  emp_name,
  department,
  sales_amount,
  sale_month,
  
 ---Average sale per de[artment
  avg(sales_amount) over (
  partition by department)  AS dept_avg_sales,
  
   ---Difference from department average
   sales_amount -  Avg(sales_amount) over (
      partition by department
   ) as deviation_from_avg
  from employee_sales;
  
  


---Q6. COUNT Count how many sales records exist per department and display 
-----it is next to every row without using GROUP BY.

select 
  emp_name,
  department,
  salary,
 count(*) over(partition by department) as  dept_count
from employee_sales;

---Q7. MIN & MAX: For each department, show the minimum and maximum sales_amount values alongside each row. 
-----Identify which employee achieved the department max.

select
 emp_name,
 department,
 salary,
 min(sales_amount) over(partition by department) as Min_dept,
 max(sales_amount) over(partition by department) as Max_dept
from employee_sales;

---Q8. LAG Compare each employee's sales_amount with their previous month's sales. 
----Calculate the month-over-month difference — who improved the most from Jan → Feb → Mar?

select
emp_name,
sale_month,
sales_amount,
Lag (sales_amount) over(
   partition by emp_name
   order by sale_month
) as previous_sales_month,

 sales_amount-Lag (sales_amount) over(
   partition by emp_name
   order by sale_month
) as month_diff
from employee_sales;


---Q9. LEAD Show each employee's next month's sales alongside the current month. 
---Flag rows where next month's sales will be higher than current.


SELECT
    emp_id,
    emp_name,
    department,
    sale_month,
    sales_amount,
    LEAD(sales_amount, 1) OVER (
        PARTITION BY emp_id
        ORDER BY sale_month
    ) AS next_month_sales
FROM employee_sales;






    