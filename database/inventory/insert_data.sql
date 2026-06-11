USE db_inventory;

INSERT INTO item_types (item_type_name)
VALUES
('Electronics'),
('Furniture'),
('Office Supplies');

INSERT INTO items
(item_name, stock, agency, description, item_type_id)
VALUES
('Laptop', 50, 'IT Department', 'Dell Latitude', 1),
('Printer', 20, 'Administration', 'HP LaserJet', 1),
('Office Chair', 30, 'General Affairs', 'Ergonomic Chair', 2),
('Notebook', 100, 'Administration', 'A4 Notebook', 3);

INSERT INTO incoming_logs
(item_id, quantity_in, incoming_date, source_agency, description, warehouse)
VALUES
(1, 10, '2025-01-10', 'Supplier A', 'Monthly procurement', 'Warehouse A'),
(1, 15, '2025-01-15', 'Supplier B', 'Additional stock', 'Warehouse A'),
(2, 5, '2025-01-10', 'Supplier A', 'Printer restock', 'Warehouse B'),
(3, 20, '2025-01-12', 'Furniture Vendor', 'New chairs', 'Warehouse C'),
(4, 50, '2025-01-10', 'Stationery Store', 'School supplies', 'Warehouse A');

INSERT INTO outgoing_logs
(item_id, quantity_out, outgoing_date, destination_agency, warehouse)
VALUES
(1, 4, '2025-01-10', 'Finance Department', 'Warehouse A'),
(1, 6, '2025-01-15', 'HR Department', 'Warehouse A'),
(2, 2, '2025-01-10', 'Marketing Department', 'Warehouse B'),
(3, 5, '2025-01-12', 'Meeting Room', 'Warehouse C'),
(4, 10, '2025-01-10', 'Training Division', 'Warehouse A');