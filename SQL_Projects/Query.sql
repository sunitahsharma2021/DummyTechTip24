use BikeStore
USE [BikeStore]
GO

/****** Object:  Table [dbo].[Categories]    Script Date: 05-Jun-26 5:38:34 PM ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [dbo].[Categories](
	[category_id] [tinyint] NOT NULL,
	[category_name] [nvarchar](50) NOT NULL,
 CONSTRAINT [PK_Categories] PRIMARY KEY CLUSTERED 
(
	[category_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO


/****** Object:  Table [dbo].[Customers]    Script Date: 05-Jun-26 5:42:28 PM ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [dbo].[Customers](
	[customer_id] [smallint] NOT NULL,
	[first_name] [nvarchar](50) NOT NULL,
	[last_name] [nvarchar](50) NOT NULL,
	[phone] [nvarchar](50) NOT NULL,
	[email] [nvarchar](50) NOT NULL,
	[street] [nvarchar](50) NOT NULL,
	[city] [nvarchar](50) NOT NULL,
	[state] [nvarchar](50) NOT NULL,
	[zip_code] [int] NOT NULL,
 CONSTRAINT [PK_Customers] PRIMARY KEY CLUSTERED 
(
	[customer_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO


SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [dbo].[Order_items](
	[order_id] [int] NOT NULL,
	[item_id] [int] NOT NULL,
	[product_id] [int] NOT NULL,
	[quantity] [int] NOT NULL,
	[list_price] [float] NOT NULL,
	[discount] [float] NOT NULL
) ON [PRIMARY]
GO

SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [dbo].[Orders](
	[order_id] [int] NOT NULL,
	[customer_id] [int] NOT NULL,
	[order_status] [int] NOT NULL,
	[order_date] [date] NOT NULL,
	[required_date] [date] NOT NULL,
	[shipped_date] [date] NULL,
	[store_id] [tinyint] NOT NULL,
	[staff_id] [tinyint] NOT NULL,
 CONSTRAINT [PK_Orders] PRIMARY KEY CLUSTERED 
(
	[order_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [dbo].[Products](
	[product_id] [int] NOT NULL,
	[product_name] [nvarchar](100) NOT NULL,
	[brand_id] [int] NOT NULL,
	[category_id] [int] NOT NULL,
	[model_year] [smallint] NOT NULL,
	[list_price] [float] NOT NULL,
 CONSTRAINT [PK_Products] PRIMARY KEY CLUSTERED 
(
	[product_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [dbo].[Staffs](
	[staff_id] [tinyint] NOT NULL,
	[first_name] [nvarchar](50) NOT NULL,
	[last_name] [nvarchar](50) NOT NULL,
	[email] [nvarchar](50) NOT NULL,
	[phone] [nvarchar](50) NOT NULL,
	[active] [tinyint] NOT NULL,
	[store_id] [tinyint] NOT NULL,
	[manager_id] [tinyint] NULL,
 CONSTRAINT [PK_Staffs] PRIMARY KEY CLUSTERED 
(
	[staff_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO


SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [dbo].[Stocks](
	[store_id] [int] NOT NULL,
	[product_id] [int] NOT NULL,
	[quantity] [int] NOT NULL
) ON [PRIMARY]
GO


SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [dbo].[Stores](
	[store_id] [int] NOT NULL,
	[store_name] [nvarchar](50) NOT NULL,
	[phone] [nvarchar](50) NOT NULL,
	[email] [nvarchar](50) NOT NULL,
	[street] [nvarchar](50) NOT NULL,
	[city] [nvarchar](50) NOT NULL,
	[state] [nvarchar](50) NOT NULL,
	[zip_code] [int] NOT NULL,
 CONSTRAINT [PK_Stores] PRIMARY KEY CLUSTERED 
(
	[store_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO


select * from Categories--Customerid
select * from Orders--customerid,order_id,storeid,staffid
select * from Customers
select * from Order_items

select * from Products --categoryid,productid,
select * from Staffs --staffid,storeid,managerid
select * from Stocks --storeid,productid
select * from Stores--storeid


--Total Categories

select count(*) as TotalCategories from Categories


--Total Customers
select count(*) as TotalCustomers from Customers


--Total Products
select count(*) as TotalProducts from Products

--Total Stores
select count(*) as TotalStores from Stores



--State wise count of Customer who placed the orders 
select count(state) as StateWiseCustomers , state from Customers C
inner join Orders O on c.customer_id=o.customer_id 
group by state order by  StateWiseCustomers desc



--Find the State wise max discount given to customer 
select max(OI.discount)as Max_Discount,c.state from Customers C
inner join Orders O on c.customer_id=o.customer_id 
INNER JOIN Stores S ON O.store_id=s.store_id 
inner join Order_items OI on OI.order_id=o.order_id
group by c.state 

-- Find the Storewise maximum stock of Product
select Sum(quantity) as MaxQuantity , product_name from Products P  
inner join  Stocks St on P.product_id=st.product_id
--left join Stores S on S.store_id=st.store_id
group by product_name order by MaxQuantity desc

-- Find the Storewise maximum stock of Product : 'Electra Townie Original 7D - 2017'
select Sum(quantity) as MaxQuantity , product_name,store_name from Products P  
inner join  Stocks St on P.product_id=st.product_id
left join Stores S on S.store_id=st.store_id
where product_name='Electra Townie Original 7D - 2017'
group by product_name,store_name order by MaxQuantity desc

--Find the Top 5 Customers who placed the orders maximum
SELECT top 5 c.customer_id, c.first_name, c.last_name,state,city ,COUNT(o.order_id) AS order_count
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name,state,city 
ORDER BY order_count DESC

--Find the Customer who placed the orders maximum whoes Customer Name ='Charolette'
SELECT top 5 c.customer_id, c.first_name, c.last_name,state,city ,order_date
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
where c.first_name='Charolette'
GROUP BY c.customer_id, c.first_name, c.last_name,state,city ,order_date



-- Find the Storewise with maximum stock amonge all stores
select Sum(quantity) as MaxQuantity from Stores S 
inner join  Stocks St on S.store_id=st.store_id
inner join Orders I on S.store_id=I.store_id


--Find the Products with less then 10 quantities as a stock in store.
  select p.product_id,product_name,p.list_price,s.quantity from Products P 
  inner join  Stocks S on s.product_id=p.product_id
  where p.product_id  in (
  select product_id 
  from Stocks st
  where st.product_id=p.product_id 
  and st.quantity<=10 )
  
-- Customers who ordered more than or equal to 3 times
  SELECT * FROM orders o 
  where customer_id 
  in  (select customer_id from Orders group by customer_id having count(customer_id)>=3 )
  

 -- Below query to very the record
  SELECT * FROM orders o 
  where customer_id =50
  








  -- Customers who ordered the most expensive product
SELECT top 1 c.customer_id, first_name, last_name,State,City,product_name,oi.list_price,p.product_id
FROM Customers c 
inner join  Orders o  on c.customer_id=o.customer_id
inner join Order_items OI on OI.order_id=o.order_id
inner join Products P on P.product_id=oi.product_id
WHERE p.product_id IN 
(
    select product_id 
		from Order_items
			where product_id in 
					(select top 1 product_id 
						from Products 
	                       order by list_price desc)
)

--below query is to verify the above result
select top 1 p.list_price ,c.customer_id,p.product_id,p.product_name from Customers c 
inner join Orders o on c.customer_id=o.customer_id
inner join Order_items OI on OI.order_id=o.order_id
inner join  Products p   on p.product_id=oi.product_id
order by p.list_price desc


-- Customers who ordered the most expensive product
SELECT top 1 c.customer_id, first_name, last_name,State,City,product_name,oi.list_price,p.product_id
FROM Customers c 
inner join  Orders o  on c.customer_id=o.customer_id
inner join Order_items OI on OI.order_id=o.order_id
inner join Products P on P.product_id=oi.product_id
WHERE p.product_id IN 
(
    select product_id 
		from Order_items
			where product_id in 
					(select top 1 product_id 
						from Products 
	                       order by list_price desc)
)

--below query is to verify the above result
select top 1 p.list_price ,c.customer_id,p.product_id,p.product_name from Customers c 
inner join Orders o on c.customer_id=o.customer_id
inner join Order_items OI on OI.order_id=o.order_id
inner join  Products p   on p.product_id=oi.product_id
order by p.list_price desc




--Find top 5 customers with total orders per customer  
With  OrdersCount as 
(
select  count(order_id) as TotalOrders,c.customer_id,first_name,last_name, state,city  from Orders O, Customers C

group by c.customer_id ,first_name,last_name,  state,city 
)
select top 5 customer_id ,TotalOrders,first_name,last_name,state,city from OrdersCount order by TotalOrders desc 


       