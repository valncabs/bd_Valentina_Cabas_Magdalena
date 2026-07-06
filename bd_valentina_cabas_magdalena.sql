QUERYS DB

-- ==========================
-- riwi_city
-- ==========================
CREATE TABLE riwi_city (
    id_city SERIAL PRIMARY KEY,
    name_city VARCHAR(80) NOT NULL UNIQUE

);



-- ==========================
-- riwi_supplier
-- ==========================
CREATE TABLE riwi_supplier (
    id_supplier SERIAL PRIMARY KEY,
    id_city INT NOT NULL,
    name_supplier VARCHAR(150) NOT NULL UNIQUE,
    CONSTRAINT fk_supplier_city
        FOREIGN KEY (id_city)
        REFERENCES riwi_city(id_city)
);



-- ==========================
-- riwi_category
-- ==========================
CREATE TABLE riwi_category (
    id_category SERIAL PRIMARY KEY,
    name_category VARCHAR(100) NOT NULL UNIQUE


);


-- ==========================
-- riwi_product
-- ==========================
CREATE TABLE riwi_product (
    id_product  SERIAL PRIMARY KEY,
    id_category INT NOT NULL,
    name_product VARCHAR(150) NOT NULL UNIQUE,

    CONSTRAINT fk_product_category
        FOREIGN KEY (id_category)
        REFERENCES riwi_category(id_category)
);



-- ==========================
-- riwi_zone
-- ==========================
CREATE TABLE riwi_zone (
    id_zone SERIAL PRIMARY KEY,
    name_zone VARCHAR(100) NOT NULL UNIQUE

);




-- ==========================
-- riwi_warehouse
-- ==========================
CREATE TABLE riwi_warehouse (
	id_warehouse SERIAL PRIMARY KEY,
    id_city INT NOT NULL,
    id_zone INT NOT NULL,
    name_warehouse VARCHAR(120) NOT NULL UNIQUE,

    CONSTRAINT fk_warehouse_city
        FOREIGN KEY (id_city)
        REFERENCES riwi_city(id_city),
    CONSTRAINT fk_warehouse_zone
        FOREIGN KEY (id_zone)
        REFERENCES riwi_zone(id_zone)

);




-- ==========================
-- riwi_movement
-- ==========================
CREATE TABLE riwi_movement (
    id_movement SERIAL PRIMARY KEY,
    movement_type TEXT NOT NULL,
	movement_date DATE NOT NULL 
);


-- ==========================
-- riwi_order
-- ==========================
CREATE TABLE riwi_order (
    id_order SERIAL PRIMARY KEY,
    purchase_order VARCHAR(30) NOT NULL UNIQUE,
    purchase_date DATE NOT NULL,
    id_supplier INT NOT NULL,

    CONSTRAINT fk_order_supplier
        FOREIGN KEY (id_supplier)
        REFERENCES riwi_supplier(id_supplier)

);

-- ==========================
-- riwi_order_detail
-- ==========================
CREATE TABLE riwi_order_detail (
    id_order_detail SERIAL PRIMARY KEY,
    id_order INT NOT NULL,
    id_product INT NOT NULL,
    id_warehouse INT NOT NULL,
    id_movement INT NOT NULL,
    quantity INT NOT NULL,
    unit_price DECIMAL(12,2) NOT NULL,

    CONSTRAINT fk_detail_order
        FOREIGN KEY (id_order)
        REFERENCES riwi_order(id_order),
    CONSTRAINT fk_detail_product
        FOREIGN KEY (id_product)
        REFERENCES riwi_product(id_product),
    CONSTRAINT fk_detail_warehouse
        FOREIGN KEY (id_warehouse)
        REFERENCES riwi_warehouse(id_warehouse),
    CONSTRAINT fk_detail_movement
        FOREIGN KEY (id_movement)
        REFERENCES riwi_movement(id_movement)

);

-- INSERCIONES

INSERT INTO riwi_city (name_city) VALUES
('Barranquilla'),
('Cartagena'),
('Santa Marta');


INSERT INTO riwi_zone (name_zone) VALUES
('Norte'),
('Central'),
('Costa')

INSERT INTO riwi_category (name_category) VALUES
('Herramientas'),
('Consumibles'),
('EPP'),
('Elementos de Protección')

INSERT INTO riwi_supplier (id_city, name_supplier) VALUES
(2, 'Aceros del Norte S.A.S'),
(1, 'Industriales S.A.S')


INSERT INTO riwi_warehouse
(id_city, id_zone, name_warehouse)
VALUES
(2,3,'Bodega '),
(2,1,'Centro Logistico');

INSERT INTO riwi_product
(id_category, name_product)
VALUES
(1,'Disco de Corte 4.5'),
(2,'Electrodo E6013'),
(3,'Guantes de Nitrilo'),
(3,'Casco Industrial');

INSERT INTO riwi_movement
(movement_type)
VALUES
('IN'),
('OUT')

INSERT INTO riwi_order
(
purchase_order,
purchase_date,
id_supplier
)
VALUES
('PO-1049','2026-04-01',1),
('PO-1041','2026-02-14',1),
('PO-1022','2026-01-01',2),
('PO-1075','2026-02-16',1)


INSERT INTO riwi_order_detail
(
id_order,
id_product,
id_warehouse,
id_movement,
quantity,
unit_price
)
VALUES

-- PO-1049
(1,1,3,3,148,115388.00),

-- PO-1041
(2,2,3,2,27,35506.00),

-- PO-1022
(3,3,3,2,70,14290.00),

-- PO-1075
(4,3,4,2,160,117524.00)


-- CONSULTA 1

SELECT
    p.id_product,
    p.name_product,
    SUM(
        CASE
            WHEN m.movement_type = 'IN' THEN od.quantity
            WHEN m.movement_type = 'OUT' THEN od.quantity
        END
    ) AS stock_available
FROM riwi_product p
INNER JOIN riwi_order_detail od
    ON p.id_product = od.id_product
INNER JOIN riwi_movement m
    ON od.id_movement = m.id_movement
GROUP BY
    p.id_product,
    p.name_product
ORDER BY
    p.name_product;


-- CONSULTA 2

SELECT

    o.purchase_date,
    w.name_warehouse,
    p.name_product,
    m.movement_type,
    od.quantity,
    od.unit_price 
FROM riwi_order_detail od

INNER JOIN riwi_order o
        ON od.id_order = o.id_order
INNER JOIN riwi_product p
        ON od.id_product = p.id_product
INNER JOIN riwi_warehouse w
        ON od.id_warehouse = w.id_warehouse
INNER JOIN riwi_movement m
        ON od.id_movement = m.id_movement

ORDER BY o.purchase_date DESC;


-- CONSULTA 3 


SELECT

    s.name_supplier,

    COUNT(o.id_order) AS total_orders,

    SUM(od.subtotal) AS total_purchased

FROM riwi_supplier s

INNER JOIN riwi_order o
        ON s.id_supplier = o.id_supplier

INNER JOIN riwi_order_detail od
        ON o.id_order = od.id_order

GROUP BY
s.id_supplier,
s.name_supplier

ORDER BY
total_purchased DESC;



-- CONSULTA 4
SELECT

    w.name_warehouse,

    COUNT(od.id_order_detail) AS total_movements

FROM riwi_warehouse w

INNER JOIN riwi_order_detail od
        ON w.id_warehouse = od.id_warehouse

GROUP BY

w.id_warehouse,
w.name_warehouse

ORDER BY

total_movements DESC;


--CONSULTA 5
SELECT

    p.name_product,

    SUM(od.quantity) AS total_quantity

FROM riwi_product p

INNER JOIN riwi_order_detail od
        ON p.id_product = od.id_product

INNER JOIN riwi_movement m
        ON od.id_movement = m.id_movement

WHERE m.movement_type = 'IN'

GROUP BY

p.id_product,
p.name_product

ORDER BY

total_quantity DESC

LIMIT 1;


--CONSULTA 6

SELECT

    w.name_warehouse,

    SUM(
        CASE
            WHEN m.movement_type = 'IN'
            THEN od.quantity * od.unit_price

            WHEN m.movement_type = 'OUT'
            THEN -(od.quantity * od.unit_price)
        END
    ) AS inventory_value

FROM riwi_warehouse w

INNER JOIN riwi_order_detail od
        ON w.id_warehouse = od.id_warehouse

INNER JOIN riwi_movement m
        ON od.id_movement = m.id_movement

GROUP BY

w.id_warehouse,
w.name_warehouse

ORDER BY

inventory_value DESC;
