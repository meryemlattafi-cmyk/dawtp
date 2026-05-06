-- Create products table for the PHP dynamic page
CREATE TABLE IF NOT EXISTS products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    reference VARCHAR(50) NOT NULL,
    image VARCHAR(200) NOT NULL,
    default_color VARCHAR(50),
    category VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Clear existing data
TRUNCATE TABLE products;

-- Insert all 20 products
INSERT INTO products (name, price, reference, image, default_color, category) VALUES
('Colorful Gel Polish', 350.00, 'NAIL001', 'colorfulgl.jpg', 'Multicolore', 'Gel Polish'),
('Pink Gel Polish', 300.00, 'NAIL002', 'pinkgl.jpg', 'Rose', 'Gel Polish'),
('Yellow Gel Polish', 320.00, 'NAIL003', 'yellowgl.jpg', 'Jaune', 'Gel Polish'),
('Red Gel Polish', 280.00, 'NAIL004', 'redgp.jpg', 'Rouge', 'Gel Polish'),
('White Gel Polish', 310.00, 'NAIL005', 'whitegl.jpg', 'Blanc', 'Gel Polish'),
('Classic French', 250.00, 'NAIL006', 'whitefm.jpg', 'Blanc', 'French'),
('Violet French', 270.00, 'NAIL007', 'redmf.jpg', 'Violet', 'French'),
('White French', 240.00, 'NAIL008', 'yellowfm.jpg', 'Blanc', 'French'),
('Pink French', 230.00, 'NAIL009', 'pinkmf.jpg', 'Rose', 'French'),
('Yellow French', 260.00, 'NAIL010', 'colorfulfm.jpg', 'Jaune', 'French'),
('Colorful Design', 800.00, 'NAIL011', 'nailsdes.jpg', 'Multicolore', 'Design'),
('Glitter Design', 950.00, 'NAIL012', 'nailsdes (2).jpg', 'Scintillant', 'Design'),
('Mixed Design', 750.00, 'NAIL013', 'nailsdes (3).jpg', 'Mixte', 'Design'),
('Mini Design', 500.00, 'NAIL014', 'nailsdes (4).jpg', 'Mini', 'Design'),
('Luxury Design', 1200.00, 'NAIL015', 'nailsdes (5).jpg', 'Luxe', 'Design'),
('Full Acrylic Set', 2000.00, 'NAIL016', 'acrynails.jpg', 'Naturel', 'Acrylic'),
('Nail Art', 1500.00, 'NAIL017', 'acrynails (2).jpg', 'Créatif', 'Acrylic'),
('Fill-in Service', 900.00, 'NAIL018', 'acrynails (3).jpg', 'Remplissage', 'Acrylic'),
('Press-on Nails', 3500.00, 'NAIL019', 'acrynails (4).jpg', 'Faux', 'Acrylic'),
('Nail Care Kit', 400.00, 'NAIL020', 'acrynails (5).jpg', 'Kit', 'Care');

SELECT CONCAT('Inserted ', ROW_COUNT(), ' products') as result;
