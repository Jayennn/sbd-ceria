CREATE DATABASE db_inventory;
USE db_inventory;

CREATE TABLE item_types (
    id INT PRIMARY KEY AUTO_INCREMENT,
    item_type_name VARCHAR(100) NOT NULL
);

CREATE TABLE items (
    id INT PRIMARY KEY AUTO_INCREMENT,
    item_name VARCHAR(100) NOT NULL,
    stock INT DEFAULT 0,
    agency VARCHAR(100),
    description TEXT,
    item_type_id INT,

    FOREIGN KEY (item_type_id) REFERENCES item_types(id)
);

CREATE TABLE incoming_logs (
    id INT PRIMARY KEY AUTO_INCREMENT,
    item_id INT NOT NULL,
    quantity_in INT NOT NULL,
    incoming_date DATE NOT NULL,
    source_agency VARCHAR(100),
    description TEXT,
    warehouse VARCHAR(100),

    FOREIGN KEY (item_id) REFERENCES items(id)
);

CREATE TABLE outgoing_logs (
    id INT PRIMARY KEY AUTO_INCREMENT,
    item_id INT NOT NULL,
    quantity_out INT NOT NULL,
    outgoing_date DATE NOT NULL,
    destination_agency VARCHAR(100),
    warehouse VARCHAR(100),

    FOREIGN KEY (item_id) REFERENCES items(id)
);