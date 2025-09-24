--creating database for retaile_sales_analysis in sql--
   create database retaile_sales_analysis;
--create tables --
   create table retaile_sales
    (transactions_id int primary key,
	 sale_date	     date,
	 sale_time	     time,
	 customer_id	 int,
	 gender          varchar(15),
	 age	         int,
	 category	     varchar(15),
	 quantiy	     int,
	 price_per_unit  float,
	 cogs            float,
	 total_sale      float
	 );

	 select * from retaile_sales
	 limit 10;

     
-- Data cleaning--
    
   select * from retaile_sales  
    where
	   transactions_id is null 
	   or
	   sale_date is null
	   or
	   sale_time is null
	   or
	   customer_id is null
	   or
	   gender is null
	   or
	   age is null
	   or
	   category is null
	   or
	   quantiy is null
	   or 
	   price_per_unit is null
	   or
	   cogs is null
	   or
	   total_sale is null;
	   
--for delete all null values from table--

	 delete  from retaile_sales  
    where
	   transactions_id is null 
	   or
	   sale_date is null
	   or
	   sale_time is null
	   or
	   customer_id is null
	   or
	   gender is null
	   or
	   age is null
	   or
	   category is null
	   or
	   quantiy is null
	   or 
	   price_per_unit is null
	   or
	   cogs is null
	   or
	   total_sale is null;

	   select * from retaile_sales

  -- Data exploration--

  --how many sales we have?--
  
    select count(*) from retaile_sales

  --how many unique customers we have?--

     select count(distinct customer_id) from retaile_sales
     

--Data analysis and Business problems and Answer--

--Q1-- write a sql query to retrieve all coloumns for sales made on '2022-11-05'.--

  select * 
    from 
	   retaile_sales
    where 
	   sale_date = '2022-11-05'

--Q2-- write a sql query to retrieve all transaction where catogery is 'clothing' and quantity is more than 4 in the month of nov 2022.

   select * 
     from 
	    retaile_sales
	 where  
	    category= 'clothing'
	 and
	    to_char(sale_date,'yyyy-mm')='2022-11'
	 and
	    quantiy >= 4

--Q3-- write a sql query to calculate the total sales for each category--

   select 
      category,
   sum(total_sale) as net_sale
   from 
      retaile_sales
   group by 1
   
--Q4-- write a sql query to find the average age of customers who purchase items from beauty category.

   select
	  round(avg(age) ,2) as avg_age
   from
      retaile_sales
   where 
      category = 'beauty'

--Q5-- write sql query to find all transaction where the total sale is greater than 1000.

   select *
     from
	   retaile_sales
	where 
	   total_sale > 1000

--Q6-- write a sql query to find the total number of transactions (transaction_id) made by each gender and each category.

  
   sele
	 gender,
	 category,
	 count(*) as total_transaction
  from  
     retaile_sales
  group by 
	 gender,
	 category
  order by 2

--Q7-- write a sql query to calculate a avg sale of each months.findout best selling months in each years.

  select
      year,
	  month,
	  avg_sale
  from
   (
  select 
      extract (year from sale_date) as year,
	  extract (month from sale_date) as month,
	  avg(total_sale) as avg_sale,
	  rank() over(partition by extract (year from sale_date) order by avg(total_sale) desc )
  from 
     retaile_sales
  group by 1,2) as t1
  where rank = 1

--Q8-- write a sql query to find the top 5 customer based on the highest total_sale.

 select
   distinct(customer_id),
   sum(total_sale) as highest_sale
 from   
    retaile_sales
 group by 1
 order by 2 desc
 limit 5

--Q9-- write a sql query to find the number of unique customers who purchased item from each category.

  select
      category,
	  count(distinct (customer_id)) as unique_customer
  from 
      retaile_sales
  group by 1

--Q10-- write a sql query to create each shifts and numbers of order(example morning<12, afternoon between 12 & 17,evening>17).

with cte1
as
  (
  
 select *, 
 case 
   when extract (hour from sale_time)<12 then 'Morning'
   when extract (hour from sale_time) between 12 and 17 then 'Afternoon'
   else 'Evening'
 end as shift
 from retaile_sales
 ) 

 select
    shift,
	count(*) as total_order
 from cte1
 group by 1
  
  


	


   





   


	 