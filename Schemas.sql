--Library Management System 2

--Create Tables

DROP TABLE IF EXISTS branch;
CREATE TABLE branch(
	branch_id VARCHAR (50) PRIMARY KEY,
	manager_id VARCHAR (50), 
	branch_address VARCHAR (50),
	contact_no VARCHAR (50) 

);

DROP TABLE IF EXISTS issued_status;
CREATE TABLE issued_status(
	issued_id VARCHAR (20) PRIMARY KEY,
	issued_member_id VARCHAR (20), --FK
	issued_book_name VARCHAR (75),
	issued_date DATE,
	issued_book_isbn VARCHAR (50), --FK
	issued_emp_id  VARCHAR (10) --FK

);

DROP TABLE IF EXISTS employees;
CREATE TABLE employees(
	emp_id VARCHAR (10) PRIMARY KEY,
	emp_name VARCHAR (25),
	position VARCHAR (30),
	salary INT,
	branch_id VARCHAR (25) --FK

);


DROP TABLE IF EXISTS books;
CREATE TABLE books(
	isbn VARCHAR (30) PRIMARY KEY,
	book_title VARCHAR (75),
	category VARCHAR (35),
	rental_price FLOAT,
	status VARCHAR (10),
	author VARCHAR (55),
	publisher VARCHAR (55)


);

DROP TABLE IF EXISTS return_status;
CREATE TABLE return_status( 
	return_id VARCHAR (15) PRIMARY KEY,
	issued_id VARCHAR (15),
	return_book_name VARCHAR (15),
	return_date DATE,
	return_book_isbn VARCHAR (15)
	

);


DROP TABLE IF EXISTS members;
CREATE TABLE members(
	member_id VARCHAR (20) PRIMARY KEY,
	member_name VARCHAR (20),
	member_address VARCHAR (25),
	reg_date DATE


);


--Foreign Key

ALTER TABLE issued_status
ADD CONSTRAINT fk_members
FOREIGN KEY (issued_member_id)
REFERENCES members(member_id);


ALTER TABLE issued_status
ADD CONSTRAINT fk_books
FOREIGN KEY (issued_book_isbn)
REFERENCES books(isbn);


ALTER TABLE issued_status
ADD CONSTRAINT fk_employees
FOREIGN KEY (issued_emp_id)
REFERENCES employees(emp_id);


ALTER TABLE employees
ADD CONSTRAINT fk_branch
FOREIGN KEY (branch_id)
REFERENCES branch(branch_id);


ALTER TABLE return_status
ADD CONSTRAINT fk_issued_status
FOREIGN KEY (issued_id)
REFERENCES issued_status(issued_id);






