-- Создание таблиц (если не существует)
CREATE TABLE IF NOT EXISTS addressbook (
  id BIGINT AUTO_INCREMENT PRIMARY KEY,
  firstname VARCHAR(255),
  lastname VARCHAR(255),
  email VARCHAR(255),
  phone VARCHAR(255),
  created DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- Вставка тестовых данных
INSERT INTO addressbook (firstname, lastname, email, phone) VALUES
('John', 'Doe', 'john@example.com', '+79001234567'),
('Jane', 'Smith', 'jane@example.com', '+79009876543');