-- Run this after DimDate and DimTime scripts

CREATE TABLE Dim_Customer (
    customer_key INT IDENTITY(1,1),
    customer_id INT NOT NULL,
    first_name NVARCHAR(200),
    last_name NVARCHAR(200),
    email VARCHAR(350),
	start_date DATETIME NOT NULL,
    end_date DATETIME,
    is_current BIT NOT NULL,
	source_system_code INT NOT NULL,

	CONSTRAINT PK_Dim_Customer PRIMARY KEY (customer_key),
    CONSTRAINT CK_Dim_Customer_Current CHECK (is_current IN (0,1))
);

CREATE TABLE Dim_Address (
    address_key INT IDENTITY(1,1),
    address_id INT NOT NULL,
    street VARCHAR(210),
    city VARCHAR(100),
    country_name VARCHAR(200),
    start_date DATETIME NOT NULL,
    end_date DATETIME,
    is_current BIT NOT NULL,
    source_system_code INT NOT NULL,

	CONSTRAINT PK_Dim_Address PRIMARY KEY (address_key),
    CONSTRAINT CK_Dim_Address_Current CHECK (is_current IN (0,1))
);

CREATE TABLE Dim_Book (
    book_key INT IDENTITY(1,1),
    book_id INT NOT NULL,
    title VARCHAR(400),
    isbn13 VARCHAR(13),
    num_pages INT,
    publication_date DATE,
    language_name VARCHAR(50),
    publisher_name NVARCHAR(1000),
    source_system_code INT NOT NULL,

    CONSTRAINT PK_Dim_Book PRIMARY KEY (book_key),
    CONSTRAINT UQ_Dim_Book UNIQUE (book_id, source_system_code)
);

CREATE TABLE Dim_Author (
    author_key INT IDENTITY(1,1),
    author_id INT NOT NULL,
    author_name VARCHAR(400),
    source_system_code INT NOT NULL,

    CONSTRAINT PK_Dim_Author PRIMARY KEY (author_key),
    CONSTRAINT UQ_Dim_Author UNIQUE (author_id, source_system_code)
);

CREATE TABLE Bridge_Book_Author (
    book_key INT NOT NULL,
    author_key INT NOT NULL,

    CONSTRAINT PK_Bridge PRIMARY KEY (book_key, author_key),

    CONSTRAINT FK_Bridge_Book FOREIGN KEY (book_key)
        REFERENCES Dim_Book(book_key),

    CONSTRAINT FK_Bridge_Author FOREIGN KEY (author_key)
        REFERENCES Dim_Author(author_key)
);

CREATE TABLE Dim_Shipping_Method (
    shipping_method_key INT IDENTITY(1,1),
    method_id INT NOT NULL,
    method_name VARCHAR(100),
    cost DECIMAL(6,2),
    source_system_code INT NOT NULL,

    CONSTRAINT PK_Dim_Shipping PRIMARY KEY (shipping_method_key),

    CONSTRAINT UQ_Shipping UNIQUE (method_id, source_system_code)
);

CREATE TABLE Dim_Order_Status (
    status_key INT IDENTITY(1,1) PRIMARY KEY,
    status_id INT NOT NULL,
    status_value VARCHAR(20) NOT NULL,
    source_system_code INT NOT NULL,
    CONSTRAINT UQ_Dim_Order_Status UNIQUE (status_id, source_system_code)
);

CREATE TABLE Fact_Sales (
    sales_key INT IDENTITY(1,1),
    order_id INT NOT NULL, -- Degenerate
    book_key INT NOT NULL,
    customer_key INT NOT NULL,
    address_key INT NOT NULL,
    shipping_method_key INT NOT NULL,
    status_key INT NOT NULL,
    date_key INT NOT NULL,
    time_key INT NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    quantity INT NOT NULL DEFAULT 1,
    total_amount AS (price * quantity),
    source_system_code INT NOT NULL,

    CONSTRAINT PK_Fact PRIMARY KEY (sales_key),

    CONSTRAINT FK_Fact_Book FOREIGN KEY (book_key)
        REFERENCES Dim_Book(book_key),

    CONSTRAINT FK_Fact_Customer FOREIGN KEY (customer_key)
        REFERENCES Dim_Customer(customer_key),

    CONSTRAINT FK_Fact_Address FOREIGN KEY (address_key)
        REFERENCES Dim_Address(address_key),

    CONSTRAINT FK_Fact_Shipping FOREIGN KEY (shipping_method_key)
        REFERENCES Dim_Shipping_Method(shipping_method_key),

    CONSTRAINT FK_Fact_Status FOREIGN KEY (status_key)
        REFERENCES Dim_Order_Status(status_key),

    CONSTRAINT FK_Fact_Date FOREIGN KEY (date_key)
        REFERENCES DimDate(DateSK),

    CONSTRAINT FK_Fact_Time FOREIGN KEY (time_key)
        REFERENCES DimTime(TimeSK)
);

CREATE INDEX IDX_Dim_Customer_Lookup
ON Dim_Customer(customer_id, source_system_code, is_current);

CREATE INDEX IDX_Dim_Address_Lookup
ON Dim_Address(address_id, source_system_code, is_current);

CREATE INDEX IDX_Fact_Customer ON Fact_Sales(customer_key);
CREATE INDEX IDX_Fact_Book ON Fact_Sales(book_key);
CREATE INDEX IDX_Fact_Date ON Fact_Sales(date_key);

CREATE UNIQUE INDEX UX_Customer_Current
ON Dim_Customer(customer_id, source_system_code)
WHERE is_current = 1;

CREATE UNIQUE INDEX UX_Address_Current
ON Dim_Address(address_id, source_system_code)
WHERE is_current = 1;

CREATE INDEX IDX_Dim_Book_Lookup
ON Dim_Book(book_id, source_system_code);

CREATE INDEX IDX_Dim_Author_Lookup
ON Dim_Author(author_id, source_system_code);

CREATE INDEX IDX_Dim_Shipping_Method_Lookup
ON Dim_Shipping_Method(method_id, source_system_code);

CREATE INDEX IDX_Dim_Order_Status_Lookup
ON Dim_Order_Status(status_id, source_system_code);