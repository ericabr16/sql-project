CREATE TABLE USER_T
	(Personnr CHAR(13) NOT NULL,
    Adress VARCHAR(30) NOT NULL,
    Email VARCHAR(30) NOT NULL,
    Phone INT NOT NULL,
    Fname VARCHAR(15) NOT NULL,
    Lname VARCHAR(15) NOT NULL,
    PRIMARY KEY (Personnr));
CREATE TABLE ORDER_T
	(Order_ID INT NOT NULL,
    Date_change DATE,
    Date_order DATE NOT NULL,
    Track_num INT NOT NULL,
    Status_order VARCHAR(10) NOT NULL,
    Payment BOOLEAN NOT NULL, 
    Personnr CHAR(13) NOT NULL,
    PRIMARY KEY (Order_ID),
    FOREIGN KEY (Personnr) REFERENCES USER_T(Personnr));
CREATE TABLE DEPARTMENT
	(Dept_ID INT NOT NULL,
    Dept_name VARCHAR(15) NOT NULL,
    Dept_desc VARCHAR(50) NOT NULL,
    Parent_ID INT NOT NULL,
    PRIMARY KEY (Dept_ID),
    FOREIGN KEY (Parent_ID) REFERENCES DEPARTMENT(Dept_ID));
CREATE TABLE PRODUCT
    (Prod_ID INT NOT NULL,
    Stock INT NOT NULL,
    Avg_rating DECIMAL(2,1),
    Prod_name VARCHAR(20) NOT NULL,
    Featured BOOLEAN,
    Prod_desc VARCHAR(50) NOT NULL,
    Link VARCHAR(30) NOT NULL, 
    Retail_price DECIMAL(6,2) NOT NULL,
    Disc_perc INT,
    tax_p INT,
    Dept_ID INT NOT NULL,
    PRIMARY KEY (Prod_ID),
    FOREIGN KEY (Dept_ID) REFERENCES DEPARTMENT(Dept_ID));
CREATE TABLE KEYWORD
	(Keyword_ID INT NOT NULL,
    Keyword VARCHAR(15) NOT NULL,
    PRIMARY KEY (Keyword_ID));
CREATE TABLE REVIEW
	(Personnr CHAR(13) NOT NULL,
    Prod_ID INT NOT NULL,
    Stars INT NOT NULL,
    Review_desc VARCHAR(50),
    FOREIGN KEY (Personnr) REFERENCES USER_T(Personnr),
    FOREIGN KEY (Prod_ID) REFERENCES PRODUCT(Prod_ID),
    PRIMARY KEY (Personnr,Prod_ID));
CREATE TABLE IS_KEYWORD_RELATED
	(Prod_ID INT NOT NULL,
    Keyword_ID INT NOT NULL,
    FOREIGN KEY (Prod_ID) REFERENCES PRODUCT(Prod_ID),
    FOREIGN KEY (Keyword_ID) REFERENCES KEYWORD(Keyword_ID),
    PRIMARY KEY (Prod_ID,Keyword_ID));
CREATE TABLE IS_ORDERED
	(Prod_ID INT NOT NULL,
    Order_ID INT NOT NULL, 
    Quantity INT NOT NULL,
    Fixed_price DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (Prod_ID) REFERENCES PRODUCT(Prod_ID),
    FOREIGN KEY (Order_ID) REFERENCES ORDER_T(Order_ID),
    PRIMARY KEY (Prod_ID,Order_ID));

ALTER TABLE USER_T
MODIFY Phone BIGINT NOT NULL;

INSERT INTO USER_T(Personnr,Adress,Email,Phone,Fname,Lname) VALUES
('20000307-3332', 'Sturegatan 13','pepa@gmail.com',34597833670,'Pepa','Sanchez'),
('19990305-2112', 'Storgatan 21','max@gmail.com',46890345418,'Max','Angstrom');


INSERT INTO DEPARTMENT (Dept_ID,Dept_name,Dept_desc,Parent_ID) VALUES
(0,'Homepage','Hi, welcome',0),
(1,'Electronics','We sell electronic things',0),
(2,'Cosmetics','We sell cosmetics',0),
(3,'Computers','We sell computers',1),
(4,'Tablets','We sell tablets',1),
(5,'Phones','We sell phones',1),
(6,'Perfumes','We sell perfumes',2),
(7,'Lipsticks','We sell lipsticks',2),
(8,'Creams','We sell creams',2);

INSERT INTO PRODUCT (Prod_ID,Stock,Avg_rating,Prod_name,Featured,Prod_desc,Link,Retail_price,Disc_perc,tax_p,Dept_ID) VALUES
(1,2,1.1,'Smartphone A1',TRUE,'Lorem ipsum dolor sit amet.', 'https://hola.com',499.99,50,11,5),
(2,2,2.2,'Smartphone A2',TRUE,'Lorem ipsum dolor sit amet.','https://hola.com',399.99,20,11,5),
(3,2,3.2,'Creme A',FALSE, 'Lorem ipsum dolor sit amet.','https://hola.com',1099.00,10,11,8),
(4,2,4.3,'Laptop Mini Z',FALSE,'Lorem ipsum dolor sit amet.','https://hola.com',899.00,20,11,3),
(5,2,5.0,'Lipstick Pro',TRUE, 'Lorem ipsum dolor sit amet.','https://hola.com',199.00,5,11,7),
(6,2,5.0,'Tablet Pro X',TRUE, 'Lorem ipsum dolor sit amet.','https://hola.com',129.00,10,11,4),
(7,2,4.4,'Tablet Pro Z',TRUE,'Lorem ipsum dolor sit amet.','https://hola.com',89.99,20,11,4),
(8,2,3.3,'Hola perfume',FALSE,'Lorem ipsum dolor sit amet.','https://hola.com',149.99,30,11,6),
(9,2,2.3,'Smartphone A4',FALSE,'Lorem ipsum dolor sit amet.','https://hola.com',299.00,20,11,5),
(10,2,2.1,'Creme Pro',FALSE, 'Lorem ipsum dolor sit amet.','https://hola.com',49.99,25,11,8);

INSERT INTO REVIEW (Personnr,Prod_ID,Stars,Review_desc) VALUES
('20000307-3332',1,5,'Very good'),
('19990305-2112',1,2,'Not so good');

INSERT INTO ORDER_T(Order_ID,Date_change,Date_order,Track_num,Status_order,Payment,Personnr) VALUES
(1,'2025-03-06','2025-03-01',1020304050,'Delivered',TRUE,'20000307-3332');

SELECT Dept_desc FROM DEPARTMENT WHERE Dept_ID=0;

ALTER TABLE DEPARTMENT
ADD COLUMN Link VARCHAR(30) NOT NULL;

SELECT Dept_name,Dept_desc,Link FROM DEPARTMENT WHERE Parent_ID=0;
SELECT Prod_name,Prod_desc,Retail_price,Link FROM PRODUCT WHERE Featured=TRUE;

INSERT INTO KEYWORD(Keyword_ID,Keyword) VALUES
(1,'Smartphone'),
(2,'Perfume');

INSERT INTO IS_KEYWORD_RELATED(Prod_ID,Keyword_ID) VALUES
(1,1),
(2,1),
(9,1),
(8,2);

SELECT Prod_ID FROM IS_KEYWORD_RELATED KR WHERE KR.Keyword_ID IN (SELECT Keyword_ID FROM IS_KEYWORD_RELATED KR WHERE KR.Prod_ID=1);

SELECT Prod_name,Prod_desc,Retail_price,Avg_rating FROM PRODUCT WHERE Dept_ID=3;

ALTER TABLE PRODUCT
MODIFY Prod_desc VARCHAR(50) NOT NULL;

SELECT * FROM PRODUCT WHERE Disc_perc!=0 ORDER BY Disc_perc DESC;

EXPLAIN SELECT * FROM PRODUCT WHERE Disc_perc != 0 ORDER BY Disc_perc DESC;
CREATE INDEX idx_product_disc_perc ON PRODUCT(Disc_perc);
EXPLAIN SELECT * FROM PRODUCT FORCE INDEX (idx_product_disc_perc) WHERE Disc_perc != 0 ORDER BY Disc_perc DESC;


SELECT Prod_name, Prod_desc, Retail_price, Avg_rating
FROM PRODUCT
WHERE Avg_rating > 4.5
ORDER BY Avg_rating DESC;

EXPLAIN
SELECT Prod_name, Prod_desc, Retail_price, Avg_rating
FROM PRODUCT
WHERE Avg_rating > 4.5
ORDER BY Avg_rating DESC;

CREATE INDEX idx_product_avg_rating ON PRODUCT (Avg_rating);

EXPLAIN
SELECT Prod_name, Prod_desc, Retail_price, Avg_rating
FROM PRODUCT
WHERE Avg_rating > 4.5
ORDER BY Avg_rating DESC;

















    
    
    
