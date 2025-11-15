----data analyst --john bryce--9297.54---
---- database פרוייקט 1 -כתיבת----
------- dalia geler-----
USE master
GO
DROP DATABASE IF EXISTS DALIA_TOURS
GO
CREATE DATABASE DALIA_TOURS
GO
USE DALIA_TOURS
---==============================--
---===טבלת  סוכנים (agents)======--
---==============================--
----טבלה זאת שומרת מידע על סוכני הנסיעות------
--כל סוכן מזוהה לפי מפתח ראשי  (agentid) מפתח ראשי
GO
DROP TABLE IF EXISTS agents

CREATE TABLE agents (
agentid INT IDENTITY (1,1)  CONSTRAINT ag_id_pk PRIMARY KEY  ,
firstname VARCHAR (50),
lastname VARCHAR (50),
email VARCHAR  (100) CONSTRAINT ag_email_ck   CHECK(email like '%@%.%'),
CONSTRAINT ag_email_un UNIQUE (email),
phone VARCHAR (50),
hiredate DATE 
 )
 GO
 ---==============================--
---===טבלת לקוחות (customers)======--
---==============================--
----טבלה זאת שומרת מידע על לקוחות החברה------
--כל  לקוח מזוהה לפי מפתח ראשי  (customerid) מפתח ראשי---

 DROP TABLE IF EXISTS customers

CREATE TABLE customers ( 
customerid INT IDENTITY (1,1) CONSTRAINT cus_id_pk PRIMARY KEY ,
firstname VARCHAR (50) NOT NULL,
lastname VARCHAR  (50) NOT NULL,
email VARCHAR (100)CONSTRAINT cus_email_ck   CHECK(email like '%@%.%') ,
CONSTRAINT cus_email_un UNIQUE (email),
phone VARCHAR (20),
country VARCHAR (20),
city VARCHAR (20),
agentid INT,
FOREIGN KEY (agentid) REFERENCES agents(agentid)
)
GO
---==============================--
---===טבלת  טיולים (tours)======--
---==============================--
----טבלה זאת שומרת מידע על הטיולים שמציעה החברה------
--כל טיול מזוהה לפי מפתח ראשי  (toursid) מפתח ראשי

DROP TABLE IF EXISTS tours
CREATE TABLE tours (
tourid INT  IDENTITY (502,1) CONSTRAINT tours_id_pk  PRIMARY KEY ,
tourname VARCHAR (100) NOT NULL,
origin VARCHAR (50),
destination VARCHAR (50),
startdate DATE,
enddate DATE,
price DECIMAL (10,2) NOT NULL
)
GO
---==============================--
---===טבלת הזמנות (bookings)======--
---==============================--
-- כל הזמנה מתייחסת ללקוח מסוים וטיול מסוים------
----   מפתח ראשי -  bookingid----- 
-----  מפתח זר - customerid ------
-----  מפתח זר-tourid ------------
-----  מפתח זר-agentid -----------

DROP TABLE IF EXISTS bookings

 CREATE TABLE bookings (
bookingid INT IDENTITY (50321,1) CONSTRAINT book_id_pk PRIMARY KEY  ,
customerid INT NOT NULL ,
tourid INT NOT NULL ,
agentid INT ,
bookingdate DATE,
numofpeople INT, 
 FOREIGN KEY (customerid) REFERENCES customers (customerid) ,
 FOREIGN KEY (tourid) REFERENCES tours(tourid),
 FOREIGN KEY (agentid) REFERENCES agents (agentid)
 )
 GO
 ---==============================--
---===טבלת תשלומים   (payments)======--
---==============================--
 ---טבלה שמרכזת מידע על תשלומי הטיולים לכל לקוח-----
-- מפתח ראשי- PaymentID----
-----   מפתח זר bookingid----
 DROP TABLE IF EXISTS payments
 CREATE TABLE payments(
paymentid INT  IDENTITY (10,1) CONSTRAINT pay_id_pk  PRIMARY KEY  ,
bookingid INT ,
paymentdate DATE  NOT NULL,
amountpaid DECIMAL (10,2)NOT NULL,
paymentbalance DECIMAL (10,2),
lastdayofpayment DATE,
 FOREIGN KEY (bookingid) REFERENCES bookings (bookingid)
 )
 
 GO
  INSERT INTO agents ( firstname, lastname,email,phone,hiredate)
  VALUES ('omer','hazan','hazan89@daliatures.co.il','052-8536987','2023-03-20'),
         ('dniel','levi','levi78@daliatures.co.il','052-8539856','2024-08-22') ,
		 ('liad','lerner','lerner97@daliatures.co.il','052-8539520','2023-08-19'),
		 ('ron','aluf','aluf54@daliatures.co.il','052-8539632','2025-01-25'),
		 ('maya','geker','geker32@daliatures.co.il','052-8539847','2024-05-20'),
		 ('hila','kerbel','kerbel65@daliatures.co.il','052-8539954','2024-04-15'),
		 ('bar','gal','gal678@daliatures.co.il','052-8539753','2022-02-19'),
		 ('alon','don','don567@daliatures.co.il','052-8539159','2024-05-04'),
		 ('ohad','tal','tal84@daliatures.co.il','052-8539357','2024-08-12')


GO
INSERT INTO  customers (firstname,lastname,email,phone,country,city,agentid)
VALUES ('aviv','geler','geler24@gmail.com','050-4325878','israel','yavne',9),
       ('eden','tal','tal52@walla.co.il','052-3258964','brazil','rio de jenero',8),
	   ('amit','blum','blum203@gmail.com','053-3258654','germany','manchester',5),
	   ('igal','arad','arad504@hotmail.co.il','054-8547963','france','paris',5),
	   ('erez','dahan','dahan87@gmail.com','050-4521368','mexico','cancon',6),
	   ('rafi','levi','levi41@walla.co.il','052-8596321','usa','los angeles',3),
	   ('edit','ben hamo','benamo98@gmail.com','053-8752369','italy','rome',4),
	   ('keren','ezra','ezra741@hotmail.co.il','054-8741253','spain','madrid',4),
	   ('ela','kfir','kfir987@walla.co.il','052-8759632','mexico','poabla',2),
	   ('gal','gamer','gamer432@gmail.com','051-5552254','france','lyon',3),
	   ('nitai','sayak','sayak852@walla.co.il','050-7896321','germany','frankfrut',1),
	   ('libi','amar','amar435@hotmail.co.il','057-8563247','israel','yafo',7),
	  ('edna','dekel','dekel546@gmail.com','058-9635487','israel','yafo',7),
	  ('tamar','basel','basel98@walla.co.il','054-8532147','usa','las vegas',9),
	  ('amram','vaknin','vaknin542@gmail.com','055-8796312','germany','manchester',9),
	  ('miriam','gal','gal876@hotmail.co.il','054-8796321','usa','los angeles',1),
	  ('sara','atias','atias765@gmail.com','052-9878521','france','paris',3),
	  ('liad','dayan','dayan765@hotmail.co.il','058-8569741','mexico','cancon',5),
	  ('liz','simon','simon564@gmail.com','052-7412589','germany','frankfrut',9),
	  ('hila','paz','paz45@hotmail.co.il','054-7582147','israel','eilat',9)
	  GO
	  INSERT INTO tours (tourname,origin,destination,startdate,enddate,price)
	  VALUES ('discover germany','usa','germany','2025-10-05','2025-10-15',5600),
	         ('conquer america','mexico','usa','2025-07-06','2025-07-26',7200), 
			 ('vamos mexico','spain','mexico','2025-08-08','2025-08-14',3500), 
			 ('la dolce vita','brazil','italy','2025-09-05','2025-09-15',2500),
			 ('hola espania','france','spain','2025-10-05','2025-10-09',3400),
			 ('trip to holy land','france','israel','2025-11-10','2025-11-16',5400),
			 ('the colors of spain','italy','spain','2025-12-05','2025-12-10',5300),
			 ('love fronm italy','israel','italy','2025-10-17','2025-10-22',6200),
			 ('from berlin to rio','germany','brazil','2025-10-24','2025-10-30',7100),
			 ('nights in france','israel','france','2025-09-24','2025-09-30',5400),
			 ('samba and champagne','brazil','france','2025-10-01','2025-10-10',3450),
			 ('house meets samba','germany','brazil','2025-10-12','2025-10-18',4100),
			 ('golden nights in jerusalem','brazil','israel','2025-10-13','2025-10-20',4300),
			 ('hola tel aviv','brazil','israel','2025-10-21','2025-10-29',4200),
			 ('from france to italy','france','italy','2025-12-06','2025-12-15',5500),
			 ('from france to germany','france','germany','2026-02-01','2026-02-06',4500),
			 ('to find america','brazil','usa','2026-01-08','2026-01-21',7500),
			 ('casino in vegas','israel','usa','2026-02-09','2026-02-19',8500),
			 ('viva spain','france','spain','2026-02-19','2026-02-25',4300),
			 ('the city of love','germany','france','2026-03-16','2026-06-22',4500),
			 ('the wall','brazil','germany','2026-03-21','2026-03-26',6200)

			 GO

			 INSERT INTO  bookings ( customerid,tourid,agentid,bookingdate,numofpeople)
			 VALUES (5,503,6,'2025-04-20',2),
			        (5,512,6,'2025-05-20',6),
					(6,514,3,'2025-05-01',3),
					(8,504,4,'2025-05-01',5),
					(9,503,2,'2025-05-25',2),
					(6,502,3,'2025-05-30',1),
					(12,511,7,'2025-05-29',4),
					(20,509,8,'2025-05-25',2),
					(11,513,1,'2025-05-23',3),
					(11,510,1,'2025-05-22',2),
					(19,513,4,'2025-05-09',1),
					(3,510,5,'2025-05-07',2),
					(17,516,3,'2025-05-24',2),
					(8,504,4,'2025-05-25',2),
					(13,511,7,'2025-05-26',4),
					(9,503,2,'2025-05-27',3),
					(10,516,3,'2025-05-30',3),
					(14,502,9,'2025-05-31',2),
					(16,502,1,'2025-05-29',5),
					(12,519,7,'2025-05-20',7),
					(15,521,9,'2025-05-19',1),
					(6,502,3,'2025-05-01',6),
					(3,513,5,'2025-05-30',4),
					(2,505,8,'2025-05-30',4),
					(1,511,9,'2025-05-29',3),
					(12,511,7,'2025-05-17',2),
					(11,517,1,'2025-05-16',1),
					(18,503,5,'2025-05-31',4),
					(5,503,6,'2025-05-19',8),
					(9,503,2,'2025-05-18',2),
					(8,508,4,'2025-05-27',3),
					(7,508,4,'2025-05-16',2),
					(4,507,5,'2025-05-19',2),
					(16,502,1,'2025-05-02',3),
					(16,502,1,'2025-05-02',3),
					(14,502,9,'2025-05-06',5),
					(4,507,5,'2025-05-06',2),
					(15,510,9,'2025-05-16',2),
					(7,509,4,'2025-05-27',1),
					(6,519,3,'2025-05-28',2)

GO

INSERT INTO payments ( bookingid,paymentdate,amountpaid,paymentbalance,lastdayofpayment)
VALUES  (50321,'2025-04-20',3000,11400,'2025-07-01'), 
       (50322,'2025-05-20',7000,13700,'2025-09-20'),
	   (50323,'2025-05-01',2900,10000,'2025-10-01'),
	   (50324,'2025-05-01',7500,10000,'2025-08-01'),
	   (50325,'2025-05-25',4400,10000,'2025-07-01'),
	   (50326,'2025-05-30',2000,3600,'2025-09-20'),
	   (50327,'2025-05-29',6600,15000,'2025-09-01'),
	   (50328,'2025-05-25',19600,30000,'2025-10-01'),
	   (50329,'2025-05-23',2300,10000,'2025-10-01'),
	   (50330,'2025-05-22',4200,10000,'2025-10-01'),
	   (50331,'2025-05-09',2100,2000,'2025-10-01'),
	   (50332,'2025-05-07',3100,4000,'2025-10-01'),
	   (50333,'2025-05-24',4200,10000,'2025-10-01'),
	   (50334,'2025-05-25',3000,455500,'2025-08-01'),
	   (50335,'2025-05-26',5600,16600,'2025-09-01'),
	   (50336,'2025-05-27',7200,14400,'2025-07-01'),
	   (50337,'2025-05-30',6500,10000,'2025-12-01'),
	   (50338,'2025-05-31',5600,5600,'2025-10-01'),
	   (50339,'2025-05-29',8000,20000,'2025-10-01'),
	   (50340,'2025-05-20',19500,40000,'2026-02-01'),
	   (50341,'2025-05-29',1000,3500,'2025-03-01'),
	   (50342,'2025-05-01',13600,20000,'2025-10-01'),
	   (50343,'2025-05-30',6400,10000,'2025-10-01'),
	   (50344,'2025-05-30',5000,5000,'2025-09-01'),
	   (50345,'2025-05-29',6200,10000,'2025-09-01'),
	   (50346,'2025-05-17',5800,5000,'2025-09-01'),
	   (50347,'2025-05-16',2000,2500,'2026-01-15'),
	   (50348,'2025-05-31',8800,20000,'2025-06-01'),
	   (50349,'2025-05-19',27900,30000,'2025-06-01'),
	   (50350,'2025-05-18',7200,7200,'2025-06-01'),
	   (50351,'2025-05-27',5900,10000,'2025-12-01'),
	   (50352,'2025-05-16',5300,5300,'2025-12-01'),
	   (50353,'2025-05-19',5400,5400,'2025-11-01'),
	   (50354,'2025-05-02',5600,11200,'2025-10-01'),
	   (50355,'2025-05-06',8000,20000,'2025-10-01'),
	   (50356,'2025-05-06',5400,5400,'2025-11-01'),
	   (50357,'2025-05-16',4200,10000,'2025-10-01'),
	   (50358,'2025-05-27',3000,3200,'2025-10-01'),
	   (50359,'2025-05-28',6400,10000,'2025-10-01')

	   --==== THE END ==----

	   -----שאילתות-------
	   ---שאילתה מספר 1-------
	   --איזה סוכן עשה הכי הרבה הזמנות-----

	   use DALIA_TOURS

SELECT  ag.agentid
       ,ag.firstname
	   ,sum (t.price*bo.numofpeople) as total
FROM agents ag  join bookings bo
ON ag.agentid=bo.agentid join tours t
ON t.tourid=bo.tourid
GROUP BY ag.agentid ,ag.firstname
ORDER BY total desc    

                ----שאילתה מספר 2------
	   -----    ?כמה הזמנות ביצע כל לקוח ? ומי 3 הלקוחות עם הכי הרבה הזמנות  ----
use DALIA_TOURS

SELECT  C.customerid 
       ,c.firstname +' '+c.lastname as "full name"
	   ,count (bo.bookingid) as total_booking
FROM customers C JOIN bookings bo
ON c.customerid =bo.customerid
GROUP BY C.customerid ,c.firstname,c.lastname
ORDER BY total_booking DESC
 
          ---- שאילתא מספר 3---------
		  ------דרג את הסוכנים לפי ההכנסות שהביאו בכל חודש------
use DALIA_TOURS
go
WITH agentmonthbook
as
(select a.agentid,a.firstname
,month(bo.bookingdate) as bookings_month
,sum (t.price* bo.numofpeople)as total
from agents a join bookings bo
on a.agentid=bo.agentid
join tours t
on bo.tourid=t.tourid
group by a.agentid,a.firstname,month(bo.bookingdate) )

SELECT firstname,bookings_month,total
,DENSE_RANK ()OVER(PARTITION BY bookings_month ORDER BY TOTAL DESC) AS "RANK"
FROM agentmonthbook
ORDER BY bookings_month,"RANK"

                  ------שאילתה 4-------
  ---- אלו יעדים היו רווחיים יותר ומה הדירוג שלהם לפי הכנסות דרג מהגבוה לנמוך----

  use DALIA_TOURS
go
WITH revenuebybooking
AS
(select t.destination
,sum (t.price* bo.numofpeople) as total
,dense_rank ()over(order by sum (t.price* bo.numofpeople) desc ) as totalrnk
from bookings bo join tours t
on bo.tourid=t.tourid
group by t.destination )
select destination,total,totalrnk
from revenuebybooking
order by totalrnk

               -------שאילתה מספר 5-------
    ------- ?מה היו סך ההכנסות של החברה בכל שנה ------- 
	use DALIA_TOURS
go
select year(bo.bookingdate) as bookingyear
,sum (t.price*bo.numofpeople) as total
from bookings bo join tours t
on bo.tourid =t.tourid
group by  year(bo.bookingdate)
order by bookingyear

  ---***  מגישה  דליה גלר ***---
  ---*** DATA ANALYST  קורס ***----
       --*** 9297.54 ***--
 ----   :-)   תודה רבה   :-) -----