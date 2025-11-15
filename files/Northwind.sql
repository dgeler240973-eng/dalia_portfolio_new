----data analyst --john bryce--9297.54---
----database WideWorldImporters -תשובות  פרוייקט 2 -----
------- Dalia Geler-----

-----  תשובה לשאלה 1 פרוייקט 2 -----
USE WideWorldImporters
GO
WITH monthly_revenu
AS
(SELECT YEAR (si.invoicedate)as invoiceyear,
MONTH (si.invoicedate)as monthly,
SUM(sil.extendedprice-sil.taxamount)as revenu_per_month
FROM  sales.invoices si join sales.invoiceLines sil
ON sil.invoiceid=si.invoiceid
GROUP BY YEAR (si.invoicedate),MONTH (si.invoicedate)),
yearly_revenu
AS
(SELECT invoiceyear, 
COUNT(monthly)as numberofdistincrmonth,
SUM (revenu_per_month)as incomeperyear,
AVG (revenu_per_month)*12  as yearlyliniarincome
FROM monthly_revenu
GROUP BY invoiceyear),
growth
AS
(SELECT  invoiceyear,numberofdistincrmonth,incomeperyear,yearlyliniarincome,
LAG (yearlyliniarincome)OVER(ORDER BY invoiceyear) as growyearly
FROM yearly_revenu),
growrate_per_year   
AS
(SELECT invoiceyear,incomeperyear,numberofdistincrmonth,yearlyliniarincome,
ROUND(((yearlyliniarincome-growyearly)/growyearly)*100,2) as precent
FROM growth)
SELECT invoiceyear,incomeperyear,numberofdistincrmonth,yearlyliniarincome,
FORMAT(precent,'N2')AS growthrate
FROM growrate_per_year 

-------------END-------------

-------תשובה לשאלה 2 פרוייקט 2-------
USE WideWorldImporters
GO
WITH revenu_quarter
AS
(SELECT YEAR(i.invoicedate)as the_year,
DATEPART(QUARTER,i.invoicedate)as the_quarter,
c.customername,
SUM(sa.extendedprice-taxamount)as revenu
FROM sales.invoices   i join sales.invoicelines sa
on i.invoiceid=sa.invoiceid
join sales.customers c 
on c.customerid=i.customerid
GROUP BY YEAR(i.invoicedate),
DATEPART(QUARTER,i.invoicedate),c.customername),
rank_customer
AS
(SELECT *,
RANK()OVER(PARTITION BY the_year,the_quarter ORDER BY revenu DESC)AS revenu_rank
FROM revenu_quarter)
SELECT the_year,the_quarter,CustomerName, revenu,revenu_rank
FROM rank_customer
WHERE revenu_rank <=5
----------END----------

--------תשובה לשאלה 3 פרוייקט 2------
USE WideWorldImporters
GO
SELECT top 10
sil.stockitemid,
sil.description AS stockitemname ,
SUM(sil.extendedprice-sil.taxamount) AS total_profit 
FROM  sales.invoicelines sil
GROUP BY sil.stockitemid,sil.description 
ORDER BY total_profit DESC
-------END--------

--------תשובה לשאלה 4 פרוייקט 2 --------
USE WideWorldImporters
GO
WITH rank_num
AS
(SELECT ROW_NUMBER ()OVER(ORDER BY ws.RecommendedRetailPrice-ws.UnitPrice DESC)AS Rn,
ws.StockItemID,ws.StockItemName,ws.UnitPrice,
ws.RecommendedRetailPrice,
ws.RecommendedRetailPrice-ws.UnitPrice AS nominalproductprofit
FROM warehouse.stockitems ws
WHERE( validto is null or  validto> GETDATE()) )
SELECT *,
DENSE_RANK()OVER(ORDER BY nominalproductprofit DESC )AS DNR
FROM rank_num
--------END--------

-------תשובה לשאלה 5 פרוייקט 2----
USE WideWorldImporters
SELECT ps.SupplierID,
CONCAT (  ps.SupplierID,'-',ps.SupplierName)as SupplierDetails,
STRING_AGG(CONCAT( ws.StockItemID,'/,',ws.StockItemName),',')as ProductDetails
FROM Purchasing.Suppliers ps  join Warehouse.StockItems ws
ON ps.SupplierID=ws.SupplierID 
WHERE ws.StockItemID is not null
GROUP BY ps.SupplierID,ps.SupplierName
ORDER BY SupplierID
------END---------

------תשובה לשאלה 6 פרוייקט 2--------
USE WideWorldImporters
SELECT top 5  c.CustomerID,ac.CityName,co.CountryName,co.Continent,  co.Region,
SUM(il.ExtendedPrice) AS TotalExtendedprice
FROM Sales.Invoices i
JOIN Sales.InvoiceLines il ON i.InvoiceID = il.InvoiceID
JOIN Sales.Customers c ON i.CustomerID = c.CustomerID
JOIN Application.Cities ac ON c.DeliveryCityID = ac.CityID
JOIN Application.StateProvinces sp ON ac.StateProvinceID = sp.StateProvinceID
JOIN Application.Countries co ON sp.CountryID = co.CountryID
GROUP BY c.CustomerID,ac.CityName,co.CountryName,co.Continent,co.Region
ORDER BY TotalExtendedprice DESC
-----END------

------תשובה לשאלה 7 פרוייקט 2------
USE WideWorldImporters
GO
WITH yearly_sales
AS
(SELECT  YEAR(si.InvoiceDate) as invoice_year,
MONTH (SI.InvoiceDate) as invoice_month,
SUM (sil.ExtendedPrice-sil.TaxAmount)as monthly_total
FROM Sales.Invoices si join Sales.InvoiceLines sil    
ON SIL.InvoiceID= SI.InvoiceID
GROUP BY YEAR(si.InvoiceDate),MONTH (SI.InvoiceDate)),
LAG_MONTH
AS 
(SELECT *,
ISNULL(LAG(monthly_total) OVER (PARTITION BY invoice_year ORDER BY invoice_month),0)AS cumulative_total_1
FROM yearly_sales)
SELECT invoice_year,right('0'+CAST(invoice_month AS VARCHAR),2)AS invoice_month_1,monthly_total,
monthly_total+ cumulative_total_1 AS cumulative_total
FROM lag_month
UNION ALL
SELECT invoice_year,'GRAND TOTAL'  ,SUM (monthly_total),SUM(monthly_total)
FROM lag_month
GROUP BY invoice_year
ORDER BY invoice_year,invoice_month_1
------END-----

-----תשובה לשאלה 8 פרוייקט 2-----
USE WideWorldImporters
GO
SELECT *
FROM (SELECT MONTH(so.orderdate)AS ordermonth,YEAR(so.orderdate)AS orderyear
FROM sales.orders as so) AS PIV
PIVOT
(COUNT (orderyear) FOR orderyear IN ([2013],[2014],[2015],[2016]))AS pivotyear
ORDER BY ordermonth
--------END-------

------תשובה לשאלה 9 פרוייקט 2------
USE WideWorldImporters
GO
WITH orderswithlag
AS
(SELECT c.customerid,c.customername,o.orderdate,
LAG(o.orderdate) OVER (PARTITION BY c.customerid ORDER BY o.OrderDate) AS previousorderdate
FROM sales.orders o
JOIN sales.customers c ON o.customerid = c.customerid),
orderdiffs
AS 
(SELECT customerid, customername,orderdate,previousorderdate,
DATEDIFF(DAY, previousorderdate, orderdate) AS daysbetweenorders
FROM orderswithlag 
WHERE previousorderdate IS NOT NULL),
avgbetween 
AS 
(SELECT customerid,
AVG(daysbetweenorders) AS avgdaysbetweenorders
FROM orderdiffs
GROUP BY customerid),
lastcustorders 
AS 
(SELECT customerid,
MAX(orderdate) AS lastcustorderdate
FROM sales.orders
GROUP BY customerid ),
lastorderintable
AS 
(SELECT MAX(orderdate) AS lastorderintable
FROM sales.orders ),
finalresult 
AS 
(SELECT o.customerid,o.customername, o.orderdate,o.previousorderdate,
 ab.avgdaysbetweenorders,lco.lastcustorderdate,loit.lastorderintable,
 DATEDIFF(DAY, lco.lastcustorderdate, loit.lastorderintable) AS dayssincelastorder,
 CASE 
   WHEN DATEDIFF(DAY, lco.lastcustorderdate, loit.lastorderintable) > ab.avgdaysbetweenorders 
   THEN 'Potential Churn'
   ELSE 'Active'
   END AS customerstatus
FROM orderswithlag o
LEFT JOIN avgbetween ab ON o.customerid = ab.customerid
LEFT JOIN lastcustorders lco ON o.customerid = lco.customerid
CROSS JOIN lastorderintable loit)
SELECT *
FROM finalresult
-----END-----

------תשובה לשאלה 10 פרוייקט 2------
USE WideWorldImporters
GO
CREATE VIEW VW_totalcustomer
AS
WITH costumer_total
AS
(SELECT sc.CustomerName,
CASE
WHEN sc.customerName like 'tailspin%'then'tali'
WHEN sc.customerName like 'wingtip%'then'wing'
ELSE  sc.customerName
END AS custumer_tali_wings
FROM Sales.customers sc)
SELECT customerName,custumer_tali_wings
FROM costumer_total
-----------------------
GO
WITH finaltest
AS
(SELECT distinct(vw.custumer_tali_wings)as sum_customer,
COUNT(vw.custumer_tali_wings)as coustomercount,
customercategoryname
FROM Sales.customers sc join VW_totalcustomer vw 
ON sc.customername=vw.customername 
join Sales.customercategories scc
ON sc.customercategoryid=scc.customercategoryid
GROUP BY vw.custumer_tali_wings,customercategoryname),
final_answer
AS 
(SELECT COUNT(coustomercount)as customercount,
customercategoryname
FROM finaltest
GROUP BY customercategoryname),
 t_g_c
 AS(SELECT  SUM(customercount) OVER () AS totalcustcount,
 customercategoryname,customercount
FROM final_answer
GROUP BY customercategoryname,customercount)
SELECT DISTINCT customercategoryname,customercount,totalcustcount,
FORMAT(100.0 * customercount / totalcustcount, '.##')+ '%' AS DistributionFactor
FROM t_g_c
--------END---------

  ---***  מגישה  דליה גלר ***---
  ---*** DATA ANALYST  קורס ***----
       --*** 9297.54 ***--
 ----   :-)   תודה רבה   (-: -----


