CREATE DATABASE [Decodeslab Internship] 
SELECT * FROM [Decodeslab Internship Datasets]

--Data Cleaning
SELECT COUNT(*) as NoCoupon FROM [Decodeslab Internship Datasets] WHERE CouponCode is NULL 
SELECT round(SUM(Totalprice), 2)  AS Total_Revenue, SUM(Quantity) AS Total_Items_Sold from [Decodeslab Internship Datasets]
SELECT orderID,
PRODUCT, ROUND(Totalprice, 2) AS Total_Revenue FROM [Decodeslab Internship Datasets]


--Basic Querying and Filtering
select PRODUCT, PaymentMethod, OrderStatus, round(TotalPrice, 2) 
from [Decodeslab Internship Datasets]
WHERE OrderStatus = 'Delivered' 

SELECT OrderID,Date,CustomerID,Quantity,ShippingAddress,PaymentMethod,OrderStatus,TrackingNumber,ItemsInCart,CouponCode,ReferralSource
Product, ROUND(UnitPrice, 2) AS Unit_Price, 
ROUND(TotalPrice, 2) AS Total_Price 
FROM [Decodeslab Internship Datasets]
WHERE Product = 'Monitor' 

SELECT OrderID,Date,CustomerID,Quantity,ShippingAddress,PaymentMethod,OrderStatus,TrackingNumber,ItemsInCart,CouponCode,ReferralSource
Product, ROUND(UnitPrice, 2) AS Unit_Price, 
ROUND(TotalPrice, 2) AS Total_Price 
FROM [Decodeslab Internship Datasets]
WHERE Product = 'chair' 
order by TotalPrice DESC

--Group by


--Total Revenue
SELECT sum(TotalPrice) AS TotalRevenue 
FROM [Decodeslab Internship Datasets]

--Total Average Revenue
SELECT AVG(TotalPrice) as AverageOrder
FROM [Decodeslab Internship Datasets]

--Total Count of Orders
select count(orderid) as TotalOrders
FROM [Decodeslab Internship Datasets]

--Top 5 Product by Revenue
select top 5
Product,
ROUND(SUM(TotalPrice), 2)AS TotalRevenue from [Decodeslab Internship Datasets]
group by product
ORDER BY TotalRevenue DESC

--Total Revenue by Payment Method
select PaymentMethod,
ROUND(sum(TotalPrice), 2) as TotalRevenue 
from[Decodeslab Internship Datasets]
GROUP BY PaymentMethod
order by TotalRevenue DESC


--Total Revenue by Referral Source
select ReferralSource,
ROUND(sum(TotalPrice), 2) as TotalRevenue 
from[Decodeslab Internship Datasets]
GROUP BY ReferralSource
order by ReferralSource DESC





