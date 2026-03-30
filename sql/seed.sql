-- 1. Insertar Categorías
INSERT INTO categories (name, description) VALUES
('Tortas Artesanales', 'Preparaciones caseras con recetas ancestrales'),
('Kuchenes del Sur', 'Kuchenes de fruta de estación y frutos secos imperdibles'),
('Alfajores y Masas', 'Alfajores de maicena y galletas de mantequilla variadas');

-- 2. Insertar Clientes
INSERT INTO customers (name, email, phone) VALUES
('Benjamin Bascur', 'benjamin@gmail.com', '+56974493834'),
('Maria Perez', 'maria.p@outlook.com', '+56989545667'),
('Camila Gutierrez', 'c.gutierrez01@outlook.com', '+56999620069'),
('Pamela Flores', 'p.f.cam@gmail.com', '+56974071313'),
('Juan Garrido', 'juan_g_j@gmail.com', '+56978809360');

-- 3. Insertar Productos (conectados por su category_id)
-- Nota: 1=Tortas, 2=Kuchenes, 3=Alfajores y masas
INSERT INTO products (category_id, name, description, price, stock) VALUES
(1, 'Torta Tres Leches', 'Bizcocho esponjoso remojado en tres leches', 15000, 10),
(1, 'Torta de Hojas', 'Torta de hojarasca con manjar casero, crema pastelera, crema y chocolate', 18000, 5),
(1, 'Torta de Zanahoria', 'Bizcocho esponjoso con relleno tradicional y nueces de la zona', 12000, 8),
(2, 'Kuchen de Nuez', 'Base de masa quebrada con abundante nuez y manjar', 10000, 12),
(2, 'Kuchen de Frambuesa', 'Kuchen con frambuesas frescas de la zona', 9500, 15),
(3, 'Alfajor de Maicena', 'Caja de 6 alfajores rellenos con mucho manjar casero', 5000, 20),
(3, 'Galletas Choco Chips', 'Caja de 16 galletitas choco chips', 4500, 25);