ATTACH DATABASE 'fitness.db';

-- 1. Таблица clients (Клиенты)
CREATE TABLE clients (
    client_id INTEGER PRIMARY KEY AUTOINCREMENT,
    full_name TEXT NOT NULL,
    birth_date DATE NOT NULL,
    gender TEXT NOT NULL,
    phone TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    registration_date DATE DEFAULT CURRENT_DATE);

-- Клиенты
INSERT INTO clients (full_name, birth_date, gender, phone, email) VALUES
('Иван Иванов', '1990-05-15', 'М', '79161234567', 'ivan@gmail.com'),
('Мария Смирнова', '1985-08-22', 'Ж', '79261234567', 'maria@yahoo.com'),
('Олег Петров', '1992-11-30', 'М', '79361234567', 'oleg@mail.ru'),
('Анна Кузнецова', '1988-03-10', 'Ж', '79461234567', 'anna@gmail.com'),
('Дмитрий Волков', '1995-07-25', 'М', '79561234567', 'dmitry@mail.com'),
('Елена Лебедева', '1991-12-05', 'Ж', '79661234567', 'elena@gmail.com'),
('Сергей Морозов', '1983-09-17', 'М', '79761234567', 'sergey@mail.com');


-- 2. Таблица trainers (Тренеры)
CREATE TABLE trainers (
    trainer_id INTEGER PRIMARY KEY AUTOINCREMENT,
    full_name TEXT NOT NULL,
    specialization TEXT NOT NULL,
    hire_date DATE NOT NULL,
    salary CHECK (salary > 0),
    phone TEXT NOT NULL UNIQUE);


-- Тренеры
INSERT INTO trainers (full_name, specialization, hire_date, salary, phone) VALUES
('Алексей Иванов', 'Кардиотренировки', '2020-01-15', 50000, '89990001111'),
('Ольга Сергеева', 'Йога', '2019-05-20', 45000, '89990002222'),
('Михаил Кузнецов', 'Тяжелая атлетика', '2018-03-10', 60000, '89990003333'),
('Ирина Петрова', 'Пилатес', '2021-07-01', 48000, '89990004444'),
('Дмитрий Смирнов', 'Боевые искусства', '2017-09-05', 55000, '89990005555'),
('Елена Васильева', 'Фитнес для женщин', '2022-02-14', 47000, '89990006666'),
('Станислав Романов', 'Стретчинг', '2019-11-23', 43000, '89990007777');


-- 3. Таблица subscriptions (Абонементы)
CREATE TABLE subscriptions (
    subscription_id INTEGER PRIMARY KEY AUTOINCREMENT,
    client_id INTEGER,
    type TEXT CHECK (type IN ('Разовый', 'Месячный', 'Годовой')),
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    price CHECK (price > 0),
    CONSTRAINT fk_client FOREIGN KEY (client_id) REFERENCES clients(client_id),
    CONSTRAINT fk_type FOREIGN KEY (client_id) REFERENCES clients(client_id);
    
    

-- Абонементы
INSERT INTO subscriptions (client_id, type, start_date, end_date, price) VALUES
(1, 'Месячный', '2023-01-01', '2023-01-31', 3000),
(2, 'Годовой', '2023-02-01', '2024-01-31', 30000),
(3, 'Разовый', '2023-03-15', '2023-03-15', 1500),
(4, 'Месячный', '2023-04-01', '2023-04-30', 3200),
(5, 'Годовой', '2023-01-15', '2024-01-14', 29000),
(6, 'Месячный', '2023-05-01', '2023-05-31', 3100),
(7, 'Разовый', '2023-06-10', '2023-06-10', 1500);


-- 4. Таблица group_classes (Групповые занятия)
CREATE TABLE group_classes (
    class_id INTEGER PRIMARY KEY AUTOINCREMENT,
    trainer_id INTEGER,
    class_name TEXT NOT NULL,
    schedule TEXT NOT NULL,
    max_participants INTEGER CHECK (max_participants > 0),
    duration_minutes INTEGER CHECK (duration_minutes > 0),
    CONSTRAINT fk_trainer FOREIGN KEY (trainer_id) REFERENCES trainers(trainer_id),
    CONSTRAINT fk_class FOREIGN KEY (class_id) REFERENCES group_classes(class_id));


-- Групповые занятия
INSERT INTO group_classes (trainer_id, class_name, schedule, max_participants, duration_minutes) VALUES
(1, 'Кардио для начинающих', 'Пн, Ср 19:00', 15, 60),
(2, 'Йога для всех', 'Вт, Чт 18:00', 20, 75),
(3, 'Тяжелая атлетика', 'Пн, Пт 17:00', 10, 90),
(4, 'Пилатес для новичков', 'Ср, Сб 10:00', 12, 60),
(5, 'Самбо для детей', 'Пн, Чт 16:00', 14, 60),
(6, 'Фитнес для женщин', 'Вт, Пт 20:00', 20, 50),
(7, 'Стретчинг', 'Ср 18:30', 15, 45);

-- 5. Таблица visits (Посещения)
CREATE TABLE visits (
    visit_id INTEGER PRIMARY KEY AUTOINCREMENT,
    client_id INTEGER,
    class_id INTEGER,
    visit_datetime DATETIME DEFAULT CURRENT_TIMESTAMP,
    visit_type TEXT CHECK (visit_type IN ('Групповое', 'Персональное', 'Свободное')),
    CONSTRAINT fk_client FOREIGN KEY (client_id) REFERENCES clients(client_id),
    CONSTRAINT fk_class FOREIGN KEY (class_id) REFERENCES group_classes(class_id));


-- Посещения
INSERT INTO visits (client_id, class_id, visit_type) VALUES
(1, 1, 'Групповое'),
(2, 2, 'Групповое'),
(3, 3, 'Персональное'),
(4, 4, 'Групповое'),
(5, NULL, 'Свободное'),
(6, 6, 'Групповое'),
(7, NULL, 'Свободное'),
(1, 3, 'Персональное'),
(2, 2, 'Групповое'),
(4, 4, 'Групповое'),
(5, 5, 'Групповое'),
(6, NULL, 'Свободное'),
(7, 7, 'Групповое');


-- 1. Все клиенты фитнес-центра
SELECT * FROM clients;

-- 2. Все клиенты женского пола
SELECT * FROM clients WHERE gender = 'Ж';

-- 3. Тренеры, отсортированные по алфавиту
SELECT * FROM trainers ORDER BY full_name ASC;

-- 4. Первые 3 групповых занятия
SELECT * FROM group_classes ORDER BY class_id LIMIT 3;

-- 5. Клиенты с email на gmail.com
SELECT * FROM 'clients' WHERE 'email' LIKE '%@gmail.com';

-- 6. Тренеры с зарплатой от 40 000 до 60 000
SELECT * FROM trainers WHERE salary BETWEEN 40000 AND 60000;

-- 7. Абонементы, оформленные в 2023 году
SELECT * FROM subscriptions WHERE start_date BETWEEN '2023-01-01' AND '2023-12-31';

-- 8. Уникальные специализации тренеров
SELECT DISTINCT specialization FROM trainers;

-- 9. Общее количество клиентов
SELECT COUNT(*) AS total_clients FROM clients;

-- 10. Количество клиентов по полу
SELECT gender, COUNT(*) AS count FROM clients GROUP BY gender;

-- 11. Минимальная, максимальная и средняя зарплата тренеров
SELECT MIN(salary) AS min_salary, MAX(salary) AS max_salary, AVG(salary) AS avg_salary FROM trainers;

-- 12. Клиенты с типами их абонементов
SELECT c.client_id, c.full_name, s.type AS subscription_type
FROM clients c
LEFT JOIN subscriptions s ON c.client_id = s.client_id;

-- 13. Клиенты с годовыми абонементами
SELECT c.*
FROM clients c
JOIN subscriptions s ON c.client_id = s.client_id
WHERE s.type = 'Годовой';

-- 14. Все тренеры, даже если у них нет занятий
SELECT t.*
FROM trainers t
LEFT JOIN group_classes gc ON t.trainer_id = gc.trainer_id;

-- 15. История посещений групповых занятий
SELECT v.visit_id, c.full_name AS client_name, gc.class_name, v.visit_datetime, v.visit_type
FROM visits v
JOIN clients c ON v.client_id = c.client_id
LEFT JOIN group_classes gc ON v.class_id = gc.class_id
ORDER BY v.visit_datetime;

-- 16. Клиенты, посетившие более 2 раз
SELECT client_id, COUNT(*) AS visit_count
FROM visits
GROUP BY client_id
HAVING COUNT(*) > 2;

-- 17. Тренеры с зарплатой выше средней
SELECT * FROM trainers WHERE salary > (SELECT AVG(salary) FROM trainers);


