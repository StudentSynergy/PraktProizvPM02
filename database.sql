-- Наполнение таблицы ролей (Roles)
INSERT INTO ROLES (role_id, role_name) VALUES
(1, 'Администратор системы'),
(2, 'Менеджер ресторана'),
(3, 'Официант'),
(4, 'Хостес'),
(5, 'Повар');

-- Наполнение таблицы пользователей (Users)
-- Пароли в реальной системе должны быть хешированы
INSERT INTO USERS (user_id, login, password_hash, full_name, phone, email, role_id) VALUES
(1, 'admin', 'admin_pass_hashed', 'Админов Админ Админович', '8(999)111-11-11', 'admin@restaurant.net', 1),
(2, 'manager_petrov', 'manager_pass_hashed', 'Петров Петр Петрович', '8(999)222-22-22', 'manager.petrov@restaurant.net', 2),
(3, 'waiter_ivanov', 'waiter_pass_hashed', 'Иванов Иван Иванович', '8(999)333-33-33', 'waiter.ivanov@restaurant.net', 3),
(4, 'waiter_sidorov', 'waiter_pass_hashed_2', 'Сидоров Сидор Сидорович', '8(999)444-44-44', 'waiter.sidorov@restaurant.net', 3),
(5, 'hostes_maria', 'hostes_pass_hashed', 'Смирнова Мария Викторовна', '8(999)555-55-55', 'hostes.maria@restaurant.net', 4),
(6, 'cook_sergey', 'cook_pass_hashed', 'Сергеев Сергей Алексеевич', '8(999)666-66-66', 'cook.sergey@restaurant.net', 5);

-- Наполнение таблицы ресторанов (Restaurants)
INSERT INTO RESTAURANTS (restaurant_id, name, address) VALUES
(1, 'Центральный', 'г. Алушта, ул. Центральная, д. 1');

-- Наполнение таблицы столиков (Tables)
INSERT INTO TABLES (table_id, restaurant_id, table_number, capacity, status) VALUES
(1, 1, 1, 4, 'free'),
(2, 1, 2, 2, 'occupied'),
(3, 1, 3, 6, 'free'),
(4, 1, 4, 4, 'reserved'),
(5, 1, 5, 8, 'occupied'),
(6, 1, 6, 2, 'free');

-- Наполнение таблицы категорий меню (Menu_Categories)
INSERT INTO MENU_CATEGORIES (category_id, name) VALUES
(1, 'Салаты'),
(2, 'Горячие блюда'),
(3, 'Супы'),
(4, 'Напитки');

-- Наполнение таблицы позиций меню (Menu_Items)
INSERT INTO MENU_ITEMS (item_id, category_id, name, description, price) VALUES
(1, 1, 'Цезарь с курицей', 'Классический салат с куриной грудкой, сухариками и соусом Цезарь', 450.00),
(2, 1, 'Греческий салат', 'Свежие овощи, сыр фета и оливки', 380.00),
(3, 2, 'Паста Карбонара', 'Спагетти с беконом в сливочном соусе', 550.00),
(4, 2, 'Стейк Рибай', 'Стейк из мраморной говядины', 1200.00),
(5, 3, 'Борщ', 'Традиционный борщ с говядиной и сметаной', 350.00),
(6, 4, 'Морс клюквенный', 'Домашний морс из свежей клюквы', 150.00);

-- Наполнение таблицы заказов (Orders)
INSERT INTO ORDERS (order_id, table_id, waiter_id, created_at, status, total_amount) VALUES
(101, 2, 3, '2025-07-15 19:10:00', 'Готовится', 1250.00),
(102, 5, 4, '2025-07-15 19:15:00', 'Принят', 1550.00);

-- Наполнение таблицы состава заказов (Order_Items)
INSERT INTO ORDER_ITEMS (order_item_id, order_id, item_id, quantity, price_per_item) VALUES
(1, 101, 1, 1, 450.00),
(2, 101, 3, 1, 550.00),
(3, 101, 6, 2, 150.00),
(4, 102, 5, 1, 350.00),
(5, 102, 4, 1, 1200.00);

