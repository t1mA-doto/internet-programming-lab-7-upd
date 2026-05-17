CREATE TABLE cars (
	id_car SERIAL PRIMARY KEY,
	manufacturer VARCHAR(10) NOT NULL,
	model VARCHAR(20) NOT NULL,
	note TEXT
);

CREATE TABLE clients (
	id_client SERIAL PRIMARY KEY,
	last_name VARCHAR(15) NOT NULL,
	name VARCHAR(10) NOT NULL,
	telephone_number TEXT NOT NULL
);

CREATE TABLE services (
	id_service SERIAL PRIMARY KEY,
	name VARCHAR(50) NOT NULL,
	starting_price INT NOT NULL,
	note TEXT
);

CREATE TABLE employees (
	id_employee SERIAL PRIMARY KEY,
	last_name VARCHAR(15) NOT NULL,
	name VARCHAR(10) NOT NULL,
	patronymic VARCHAR(15),
	job_title VARCHAR(20) NOT NULL,
	telephone_number TEXT NOT NULL
);

CREATE TABLE work_details (
	id_service INT NOT NULL,
	id_car INT NOT NULL,
	id_client INT NOT NULL,
	id_employee INT NOT NULL,
	entry_date DATE NOT NULL,
	status BOOLEAN NOT NULL,
	summary_price INT NULL,
	FOREIGN KEY(id_service)
	REFERENCES services(id_service),
	FOREIGN KEY(id_car)
	REFERENCES cars(id_car),
	FOREIGN KEY(id_client)
	REFERENCES clients(id_client),
	FOREIGN KEY(id_employee)
	REFERENCES employees(id_employee)
);

INSERT INTO cars (id_car, manufacturer, model, note) VALUES
(1, 'Toyota', 'Land Cruiser Prado', 'Оклейка пленкой всего кузова'),
(2, 'Honda', 'Fit', 'Полировка фар'),
(3, 'KIA', 'Rio', 'Химчистка салона'),
(4, 'BMW', 'X5', 'Оклейка фар'),
(5, 'M-Benz', 'GLS300', 'Мойка'),
(6, 'Toyota', 'Crown', 'Мойка'),
(7, 'Nissan', 'Tiida', 'Полировка всего кузова + химчистка салона'),
(8, 'Lexus', '350RX', 'Полировка лобового стекла'),
(9, 'Hyundai', 'Elantra', 'Химчистка салона'),
(10, 'Volkswagen', 'Passat', 'Оклейка пленкой всего кузова'),
(11, 'Honda', 'CR-V', 'Оклейка пленкой всего кузова'),
(12, 'KIA', 'Mohave', 'Оклейка пленкой зон риска'),
(13, 'Lexus', '570', 'Полировка всего кузова + оклейка пленкой всего кузова'),
(14, 'BMW', 'X1', 'Мойка'),
(15, 'Geely', 'Coolray', 'Полировка фар'),
(16, 'Changan', 'CS75 Plus', ''),
(17, 'Haval', 'Jolion', 'Ремонт сколов'),
(18, 'Suzuki', 'Swift', 'Оклейка пленкой всего кузова'),
(19, 'Mitsubishi', 'Forester', 'Ремонт сколов'),
(20, 'FAW', 'Bestune', 'Керамика'),
(21, 'Infiniti', 'QX80', 'Оклейка пленкой всего кузова'),
(22, 'Honda', 'Civic', 'Оклейка пленкой всего кузова'),
(23, 'KIA', 'Sportage', ''),
(24, 'M-Benz', 'GLE 350', 'Оклейка пленкой зон риска'),
(25, 'Volkswagen', 'Lamando', 'Жидкое стекло'),
(26, 'Chery', 'Tiggo', 'Керамика'),
(27, 'Audi', 'Q7', 'Жидкое стекло + полировка'),
(28, 'Toyota', 'Camry', 'Мойка + полировка'),
(29, 'Mazda', 'Mazda3', ''),
(30, 'Honda', 'Accord', 'Ремонт сколов');

INSERT INTO clients (id_client, last_name, name, telephone_number) VALUES
(1, 'Иванов', 'Иван', '+79144816749'),
(2, 'Петров', 'Сергей', '+79145176290'),
(3, 'Ульзутуева', 'Светлана', '+79967809841'),
(4, 'Абрамов', 'Владимир', '+79244936709'),
(5, 'Пивнов', 'Вадим', '+79241220749'),
(6, 'Сергиенко', 'Алексей', '+79144523319'),
(7, 'Пирогова', 'Александра', '+79145126398'),
(8, 'Подойницын', 'Дмитрий', '+79149085641'),
(9, 'Донской', 'Константин', '+79245764310'),
(10, 'Ивачева', 'Вероника', '+79956721172'),
(11, 'Гальцева', 'Анна', '+79243271818'),
(12, 'Дмитриенко', 'Иван', '+79644509973'),
(13, 'Фахрутдинов', 'Ренат', '+79145276787'),
(14, 'Аслямов', 'Ибрагим', '+79967810276'),
(15, 'Сапрыкин', 'Назар', '+79141230933'),
(16, 'Краснова', 'Ева', '+79147935690'),
(17, 'Синько', 'Петр', '+79644157675'),
(18, 'Паскеев', 'Михаил', '+79960240921'),
(19, 'Васьков', 'Сергей', '+79145612317'),
(20, 'Корнеева', 'Анастасия', '+79149115267'),
(21, 'Гуменюк', 'Илья', '+79646477667'),
(22, 'Забелин', 'Кирилл', '+79248890131'),
(23, 'Кайнов', 'Вадим', '+79243171820'),
(24, 'Яковлев', 'Владимир', '+79145154130'),
(25, 'Игнатьев', 'Павел', '+79643471890'),
(26, 'Михайлова', 'Полина', '+79141379113'),
(27, 'Павлов', 'Степан', '+79242734767'),
(28, 'Анисимов', 'Константин', '+79641764539'),
(29, 'Габдулян', 'Вартан', '+79141199119'),
(30, 'Яценко', 'Татьяна', '+79147896510');

INSERT INTO services (id_service, name, starting_price, note) VALUES
(1, 'Детейлинг-мойка', '5000', 'Комплексная и углубленная мойка автомобиля, с использованием профессиональных очищающих средств.'),
(2, 'Полировка кузова', '10000', 'Обработка лакокрасочного покрытия с целью удаления мелких царапин, потертостей, окислений и других дефектов, а также восстановления блеска и гладкости поверхности автомобиля.'),
(3, 'Защитное покрытие (жидкое стекло/керамика)', '15000', 'Специальные составы, наносимые на кузов автомобиля для создания защитного слоя, который улучшает внешний вид и защищает лакокрасочное покрытие от внешних воздействий, в частности от царапин и мелких сколов.'),
(4, 'Химчистка салона', '20000', 'Комплексная и глубокая очистка интерьера автомобиля, включающая в себя не только удаление видимых загрязнений, но и устранение запахов, дезинфекцию и защиту материалов.'),
(5, 'Оклейка кузова и салона антигравийной плёнкой', '10000', 'Нанесение прозрачной защитной пленки на поверхность кузова и салона, чтобы защитить их от механических повреждений, таких как сколы, царапины, потертости и другие дефекты, вызванные воздействием гравия, песка, насекомых и других факторов.'),
(6, 'Беспокрасочный ремонт царапин (сколов)', '1000', 'Метод восстановления лакокрасочного покрытия кузова без использования краски, позволяющий удалить или скрыть мелкие дефекты (царапины, сколы) с помощью специальных инструментов и полиролей.');


INSERT INTO employees (id_employee, last_name, name, patronymic, job_title, telephone_number) VALUES
(1, 'Анохин', 'Константин', 'Викторович', 'Директор', '+79148058828'),
(2, 'Иванов', 'Алексей', '', 'Мастер-детейлер', '+79243809176'),
(3, 'Петров', 'Дмитрий', '', 'Полировщик', '+79960254129');

INSERT INTO work_details (id_service, id_car, id_client, id_employee, entry_date, status, summary_price) VALUES
(1, 5, 1, 3, '2026-02-13', true, NULL),
(1, 6, 2, 3, '2026-02-14', true, NULL),
(1, 14, 3, 3, '2026-02-15', true, NULL),
(1, 28, 4, 3, '2026-02-16', true, NULL),
(2, 2, 5, 3, '2026-02-18', true, NULL),
(2, 7, 6, 3, '2026-02-19', true, NULL),
(2, 8, 7, 3, '2026-02-20', true, NULL),
(2, 13, 8, 3, '2026-02-22', true, NULL),
(2, 15, 9, 3, '2026-02-24', true, NULL),
(2, 27, 10, 3, '2026-02-27', true, NULL),
(2, 28, 4, 3, '2026-02-17', true, NULL),
(3, 20, 12, 1, '2026-03-04', true, NULL),
(3, 25, 13, 2, '2026-03-07', true, NULL),
(3, 26, 14, 2, '2026-03-10', true, NULL),
(3, 27, 10, 2, '2026-02-28', true, NULL),
(4, 3, 16, 1, '2026-03-17', true, NULL),
(4, 7, 6, 1, '2026-02-19', true, NULL),
(4, 9, 18, 2, '2026-03-21', true, NULL),
(5, 1, 19, 1, '2026-03-24', true, NULL),
(5, 10, 20, 2, '2026-03-28', true, NULL),
(5, 11, 21, 1, '2026-04-03', true, NULL),
(5, 12, 22, 1, '2026-04-09', true, NULL),
(5, 13, 8, 2, '2026-02-22', true, NULL),
(5, 18, 24, 1, '2026-04-14', true, NULL),
(5, 21, 25, 1, '2026-04-19', true, NULL),
(5, 22, 26, 2, '2026-04-23', true, NULL),
(5, 24, 27, 1, '2026-04-27', true, NULL),
(6, 17, 28, 2, '2026-05-01', false, NULL),
(6, 19, 29, 2, '2026-05-06', false, NULL),
(6, 30, 30, 1, '2026-05-11', false, NULL);
------------------------------------------------------
CREATE INDEX idx_clients_name_lname 
ON clients (last_name, name);

CREATE UNIQUE INDEX idx_clients_telephone 
ON clients (telephone_number);

CREATE INDEX idx_cars
ON cars (manufacturer, model, note);

CREATE INDEX idx_services
ON services (name, starting_price, note);

CREATE INDEX idx_emp1
ON employees (last_name, name, patronymic, job_title);

CREATE UNIQUE INDEX idx_emp2 
ON employees (telephone_number);

CREATE INDEX idx_wrk
ON work_details (id_service, id_car, id_client, id_employee, entry_date, status, summary_price);
-----------------------------------------------------------------------------------------------------
INSERT INTO clients (id_client, last_name, name, telephone_number) VALUES
(31, 'Сидоров', 'Геннадий', '+79141289099');

INSERT INTO clients (id_client, last_name, name, telephone_number) VALUES
(32, 'Васильева', 'Марина', '+79242291249');

INSERT INTO clients (id_client, last_name, name, telephone_number) VALUES
(33, 'Алексеева', 'Ульяна', '+79143214319');

INSERT INTO cars (id_car, manufacturer, model, note) VALUES
(31, 'Toyota', 'Fielder', 'Полировка фар'),
(32, 'Mazda', 'Miata', 'Мойка'),
(33, 'Suzuki', 'Hustler', 'Оклейка плёнкой');

INSERT INTO work_details (id_service, id_car, id_client, id_employee, entry_date, status, summary_price) VALUES
(2, 31, 31, 3, '2026-05-15', false, NULL),
(1, 32, 32, 2, '2026-05-18', false, NULL),
(5, 33, 33, 1, '2026-05-21', false, NULL);
-------------------------------------------------------------------------------------------------------------------
UPDATE clients
SET telephone_number = '+79146728909'
WHERE id_client = 5;

UPDATE work_details
SET id_employee = 3
WHERE id_car = 32;

UPDATE work_details
SET status = true
WHERE entry_date = '2026-05-01';
---------------------------------------------------------------------------------------------------------
DELETE FROM work_details WHERE id_client = 31;

DELETE FROM cars WHERE id_car = 31;

DELETE FROM clients WHERE id_client = 31;
----------------------------------------------------------------------------------------------------------
INSERT INTO work_details (id_service, id_car, id_client, id_employee, entry_date, status)
SELECT 1, c.id_car,
       (SELECT id_client FROM clients LIMIT 1),
       (SELECT id_employee FROM employees LIMIT 1),
       CURRENT_DATE, false
FROM cars c
WHERE c.id_car NOT IN (
    SELECT id_car FROM work_details
);
-------------------------------------------------------------------------------------------------------------
INSERT INTO work_details (id_service, id_car, id_client, id_employee, entry_date, status)
SELECT 2,
       (SELECT id_car FROM cars LIMIT 1),
       cl.id_client,
       (SELECT id_employee FROM employees LIMIT 1),
       CURRENT_DATE, false
FROM clients cl
WHERE cl.id_client NOT IN (
    SELECT id_client FROM work_details
);
--------------------------------------------------------------------------------------------------------------
INSERT INTO work_details (id_service, id_car, id_client, id_employee, entry_date, status)
SELECT s.id_service,
       (SELECT id_car FROM cars LIMIT 1),
       (SELECT id_client FROM clients LIMIT 1),
       (SELECT id_employee FROM employees LIMIT 1),
       CURRENT_DATE, false
FROM services s
WHERE s.id_service NOT IN (
    SELECT id_service FROM work_details
);
--------------------------------------------------------------------------------------------------------------
UPDATE work_details
SET id_employee = (
    SELECT id_employee
    FROM employees
    WHERE job_title = 'Полировщик'
    LIMIT 1
)
WHERE id_service IN (
    SELECT id_service
    FROM services
    WHERE name LIKE '%Полировка%'
);
---------------------------------------------------------------------------------------------------------------
UPDATE work_details
SET status = true
WHERE id_client IN (
    SELECT id_client
    FROM clients
    WHERE last_name = 'Иванов'
);
------------------------------------------------------------------------------------------------------------------
UPDATE work_details
SET id_employee = (
    SELECT id_employee FROM employees
    WHERE job_title = 'Директор'
    LIMIT 1
)
WHERE id_service IN (
    SELECT id_service
    FROM services
    WHERE starting_price > 15000
);
--------------------------------------------------------------------------------------------------------------------
DELETE FROM work_details
WHERE id_car IN (
    SELECT id_car
    FROM cars
    WHERE manufacturer = 'Toyota'
);
---------------------------------------------------------------------------------------------------------------------
DELETE FROM work_details
WHERE id_car IN (
    SELECT id_car
    FROM cars
    WHERE note = '' OR note IS NULL
);
------------------------------------------------------------------------------------------------------------------------
DELETE FROM work_details
WHERE status = true
AND id_client IN (
    SELECT id_client
    FROM clients
    WHERE telephone_number LIKE '+7995%'
);
------------------------------------------------------------------------------------------------------------
UPDATE work_details
SET entry_date = '2026-06-08'
WHERE id_client = 23;
-----------------------------------------------------------------------------------------------------------------
CREATE VIEW view_expensive_services AS
SELECT
    wd.id_service AS "ID услуги",
    s.name AS "Наименование услуги",
    s.starting_price AS "Начальная цена",
    wd.id_car AS "ID авто",
    wd.id_client AS "ID клиента",
    wd.id_employee AS "ID сотрудника",
    to_char(wd.entry_date, 'DD.MM.YYYY') AS "Дата поступления авто в работу",
    wd.status AS Статус
FROM work_details wd
JOIN services s
	ON wd.id_service = s.id_service
WHERE s.starting_price > 10000;

SELECT *
FROM view_expensive_services;
-----------------------------------------------------------------------------------------------------------------------------
CREATE VIEW view_polishing_jobs AS
SELECT
    wd.id_service AS "ID услуги",
    s.name AS "Наименование услуги",
    c.manufacturer "Марка авто",
    c.model "Модель авто",
    cl.last_name "Фамилия клиента",
    cl.name AS "Имя клиента",
    e.last_name AS "Фамилия сотрудника",
    to_char(wd.entry_date, 'DD.MM.YYYY') AS "Дата поступления авто в работу",
    wd.status AS Статус
FROM work_details wd
JOIN services s
	ON wd.id_service = s.id_service
JOIN cars c
	ON wd.id_car = c.id_car
JOIN clients cl
	ON wd.id_client = cl.id_client
JOIN employees e
	ON wd.id_employee = e.id_employee
WHERE s.name LIKE '%Полировка%';

SELECT *
FROM view_polishing_jobs;
---------------------------------------------------------------------------------------------------------------
CREATE VIEW view_may_2026_orders AS
SELECT
    wd.id_service "ID услуги",
    s.name AS "Наименование услуги",
    c.manufacturer AS "Марка авто",
    c.model AS "Модель авто",
    cl.last_name AS "Фамилия клиента",
    cl.name AS "Имя клиента",
    e.last_name AS "Фамилия сотрудника",
    to_char(wd.entry_date, 'DD.MM.YYYY') AS "Дата поступления авто в работу",
    wd.status AS Статус
FROM work_details wd
JOIN services s
	ON wd.id_service = s.id_service
JOIN cars c
	ON wd.id_car = c.id_car
JOIN clients cl
	ON wd.id_client = cl.id_client
JOIN employees e
	ON wd.id_employee = e.id_employee
WHERE wd.entry_date BETWEEN '2026-05-01' AND '2026-05-31';

SELECT *
FROM view_may_2026_orders;
-------------------------------------------------------------------------------------------------------------------------
CREATE VIEW view_completed_services AS
SELECT 
    c.last_name || ' ' || c.name AS Клиент,
    car.manufacturer || ' ' || car.model AS Автомобиль,
    s.name AS "Наименование услуги",
    e.last_name || ' ' || e.name AS Сотрудник,
	to_char(wd.entry_date, 'DD.MM.YYYY') AS "Дата поступления авто в работу",
    wd.status AS Статус
FROM work_details wd
JOIN clients c 
    ON wd.id_client = c.id_client
JOIN cars car 
    ON wd.id_car = car.id_car
JOIN services s 
    ON wd.id_service = s.id_service
JOIN employees e 
    ON wd.id_employee = e.id_employee
WHERE wd.status = true;

SELECT *
FROM view_completed_services;
-----------------------------------------------------------
CREATE VIEW view_employee_orders AS
SELECT
	e.last_name || ' ' || e.name AS Сотрудник,
	e.job_title AS Должность,
	s.name AS "Наименование услуги",
	car.manufacturer || ' ' || car.model AS Автомобиль,
	to_char(wd.entry_date, 'DD.MM.YYYY') AS "Дата поступления авто в работу"
FROM work_details wd
JOIN employees e
	ON wd.id_employee = e.id_employee
JOIN services s
	ON wd.id_service = s.id_service
JOIN cars car 
	ON wd.id_car = car.id_car;

SELECT *
FROM view_employee_orders
------------------------------------------------------------------------------
CREATE VIEW view_client_service_history AS
SELECT 
	c.last_name || ' ' || c.name AS Клиент,
	car.manufacturer || ' ' || car.model AS Автомобиль,
	s.name AS "Наименование услуги",
	to_char(wd.entry_date, 'DD.MM.YYYY') AS "Дата поступления авто в работу",
	wd.status AS Статус
FROM work_details wd
JOIN clients c
	ON wd.id_client = c.id_client
JOIN cars car
	ON wd.id_car = car.id_car
JOIN services s
	ON wd.id_service = s.id_service;

SELECT *
FROM view_client_service_history
WHERE Клиент = 'Михайлова Полина'
-------------------------------------------------------------------------------
CREATE VIEW view_new_clients AS
SELECT
	last_name || ' ' || name AS Клиент,
	telephone_number "Номер телефона"
FROM clients
WHERE id_client NOT IN (
    SELECT id_client 
    FROM work_details
);

SELECT *
FROM view_new_clients;
--------------------------------------------------------------
CREATE VIEW view_popular_services AS
SELECT
	name AS "Наименование услуги",
	starting_price AS "Начальная цена"
FROM services
WHERE id_service IN (
    SELECT id_service
    FROM work_details
    GROUP BY id_service
    HAVING COUNT(*) > (
        SELECT COUNT(*) * 1.0 / (SELECT COUNT(*) FROM services)
        FROM work_details
    )
);

SELECT *
FROM view_popular_services;
------------------------------------------------------------------------------------------------
CREATE VIEW view_client_last_service AS
SELECT
    cl.last_name || ' ' || cl.name AS Клиент,
    cl.telephone_number "Номер телефона клиента",
    (SELECT TO_CHAR(MAX(wd.entry_date), 'DD-MM-YYYY')
     FROM work_details wd
     WHERE wd.id_client = cl.id_client
       AND wd.status = true) AS "Дата последнего обслуживания",
    (SELECT s.name
     FROM work_details wd2
     JOIN services s ON s.id_service = wd2.id_service
     WHERE wd2.id_client = cl.id_client
       AND wd2.entry_date = (
           SELECT MAX(wd3.entry_date)
           FROM work_details wd3
           WHERE wd3.id_client = cl.id_client
             AND wd3.status = true)
     LIMIT 1) AS last_service

FROM clients cl
WHERE EXISTS (
    SELECT 1 
    FROM work_details wd 
    WHERE wd.id_client = cl.id_client 
      AND wd.status = true)
ORDER BY "Дата последнего обслуживания" DESC;

SELECT *
FROM view_client_last_service;
-----------------------------------------------------------------------------------------------------------------------
CREATE VIEW view_employee_performance AS
SELECT 
    e.last_name || ' ' || e.name AS Сотрудник,
    COUNT(wd.id_car) AS "Всего выполнено заказов",
    SUM(COALESCE(wd.summary_price, s.starting_price)) AS "Суммарная выручка"
FROM employees e
JOIN work_details wd
	ON e.id_employee = wd.id_employee
JOIN services s 
ON wd.id_service = s.id_service
WHERE wd.status = true AND wd.entry_date BETWEEN '2026-01-01' AND '2026-05-31'
GROUP BY e.id_employee, e.last_name, e.name
ORDER BY Сотрудник;

SELECT *
FROM view_employee_performance;
----------------------------------------------------------------------------------------------------------------
CREATE VIEW view_employee_revenue_share AS
SELECT 
    e.last_name || ' ' || e.name AS Сотрудник,
    s.name AS "Наименование услуги",
    s.starting_price "Минимальная стоимость услуги",
    ROUND((s.starting_price::numeric / 	
        SUM(s.starting_price) OVER (PARTITION BY e.id_employee)) * 100, 2) AS "Доля услуги в общем доходе мастера"
FROM work_details wd
JOIN services s ON wd.id_service = s.id_service
JOIN employees e ON wd.id_employee = e.id_employee
WHERE wd.status = true;

SELECT *
FROM view_employee_revenue_share
ORDER BY Сотрудник;
--------------------------------------------------------------------------------------------------------------
CREATE VIEW view_client_rating_simple AS
SELECT 
    last_name AS Фамилия, 
    name AS Имя, 
    total_visits AS "Всего посещений",
    DENSE_RANK() OVER (ORDER BY total_visits DESC) AS "Рейтинг клиента"
FROM (
    SELECT 
        cl.last_name, 
        cl.name, 
        COUNT(wd.id_car) as total_visits
    FROM clients cl
    LEFT JOIN work_details wd ON cl.id_client = wd.id_client
    GROUP BY cl.id_client, cl.last_name, cl.name
) AS subquery;

SELECT *
FROM view_client_rating_simple;
-------------------------------------------------------------------------------------------------------------
CREATE VIEW view_service_tier_analysis AS
SELECT 
    s.name AS "Наименование услуги",
    s.starting_price "Минимальная стоимость услуги",
    to_char(wd.entry_date, 'DD.MM.YYYY') AS "Дата поступления авто в работу",
    NTILE(3) OVER (ORDER BY s.starting_price DESC) AS "Ценовая категория"
FROM work_details wd
JOIN services s ON wd.id_service = s.id_service;

SELECT 
    "Наименование услуги", 
    "Минимальная стоимость услуги", 
    CASE 
        WHEN "Ценовая категория" = 1 THEN 'Дорогая'
        WHEN "Ценовая категория" = 2 THEN 'Средняя'
        ELSE 'Эконом'
    END AS "Ценовая категория"
FROM view_service_tier_analysis
ORDER BY "Наименование услуги";
-------------------------------------------------------------------------------------------
WITH completed_jobs AS (
    SELECT
        wd.id_employee,
        COUNT(*) AS jobs_count,
        SUM(COALESCE(wd.summary_price, s.starting_price)) AS total_income
    FROM work_details wd
    JOIN services s ON s.id_service = wd.id_service
    WHERE wd.status = true
      AND wd.entry_date BETWEEN '2026-03-01' AND '2026-04-30'
    GROUP BY wd.id_employee
)
SELECT
    e.last_name || ' ' || e.name AS Сотрудник,
    cj.jobs_count AS "Количество выполненных заказов",
    cj.total_income AS "Доход всего"
FROM completed_jobs cj
JOIN employees e
	ON e.id_employee = cj.id_employee
ORDER BY cj.total_income DESC;
---------------------------------------------------------------------------------------
WITH active_orders AS (
    SELECT
        wd.id_service,
        wd.id_car,
        wd.id_client,
        wd.id_employee,
        wd.entry_date
    FROM work_details wd
    WHERE wd.status = false
)
SELECT
    c.last_name || ' ' || c.name AS Клиент,
    car.manufacturer || ' ' || car.model AS Автомобиль,
    s.name AS Услуга,
    e.last_name || ' ' || e.name AS Сотрудник,
    to_char(ao.entry_date, 'DD.MM.YYYY') AS "Дата поступления авто в работу"
FROM active_orders ao
JOIN clients c
	ON c.id_client = ao.id_client
JOIN cars car
	ON car.id_car = ao.id_car
JOIN services s
	ON s.id_service = ao.id_service
JOIN employees e
	ON e.id_employee = ao.id_employee
ORDER BY ao.entry_date;
----------------------------------------------------------------------------------------------
CREATE TEMPORARY TABLE temp_employee_stats AS
SELECT 
    e.id_employee,
    e.last_name,
    e.name,
    e.job_title,
    COUNT(w.id_service) AS completed_services
FROM employees e
JOIN work_details w 
    ON e.id_employee = w.id_employee
WHERE w.status = true
GROUP BY 
    e.id_employee,
    e.last_name,
    e.name,
    e.job_title;

SELECT 
    last_name || ' ' || name AS Сотрудник,
    job_title AS Должность,
    completed_services AS "Выполненные услуги"
FROM temp_employee_stats
ORDER BY completed_services DESC;
------------------------------------------------------------------------------------------------
CREATE TEMPORARY TABLE temp_client_total AS
SELECT
    c.id_client,
    c.last_name,
    c.name,
    COUNT(w.id_service) AS total_orders,
    SUM(s.starting_price) AS total_spent
FROM clients c
JOIN work_details w
    ON c.id_client = w.id_client
JOIN services s
    ON w.id_service = s.id_service
WHERE w.status = true
GROUP BY
    c.id_client,
    c.last_name,
    c.name;

SELECT
    last_name || ' ' || name AS Клиент,
    total_orders AS "Всего заказов",
    total_spent AS "Всего потрачено на услуги"
FROM temp_client_total
WHERE total_orders >= 1
ORDER BY total_spent DESC;
--------------------------------------------------------------------------------------------
CREATE PROCEDURE get_client_total_price(
    IN p_client_id INT,
    OUT p_total_price INT
)
LANGUAGE plpgsql
AS $$
BEGIN
    SELECT COALESCE(SUM(s.starting_price), 0)
    INTO p_total_price
    FROM work_details wd
    JOIN services s ON s.id_service = wd.id_service
    WHERE wd.id_client = p_client_id;
END;
$$;

CALL get_client_total_price(8, NULL);
---------------------------------------------------------------------------------------	--
CREATE FUNCTION calc_service_price(p_service_id INT)
RETURNS INT
LANGUAGE SQL
AS $$
    SELECT ROUND(
        starting_price *
        CASE
            WHEN name = 'Детейлинг-мойка' THEN 1.00
            WHEN name = 'Полировка кузова' THEN 2.30
            WHEN name LIKE 'Защитное покрытие%' THEN 2.10
            WHEN name = 'Химчистка салона' THEN 2.00
            WHEN name LIKE 'Оклейка кузова%' THEN 2.5
            WHEN name LIKE 'Беспокрасочный ремонт царапин (сколов)' THEN 1.6
            ELSE 1.00
        END)::INT
    FROM services
    WHERE id_service = p_service_id;
$$;

SELECT
    name AS "Наименование услуги",
    starting_price AS "Начальная цена",
    calc_service_price(id_service) AS "Итоговая цена"
FROM services;
----------------------------------------------------------------------------------------------
CREATE FUNCTION get_works_by_date_range(start_date DATE, end_date DATE)
RETURNS TABLE (
    "Дата поступления" DATE,
    "Автомобиль" VARCHAR,
    "Клиент" VARCHAR,
    "Наименование услуги" VARCHAR,
    "Сотрудник" VARCHAR,
    "Статус" BOOLEAN,
    "Итоговая цена" INT)
LANGUAGE SQL
AS $$
    SELECT
        w.entry_date,
        c.manufacturer || ' ' || c.model,
        cl.last_name || ' ' || cl.name,
        s.name,
        e.last_name || ' ' || e.name,
        w.status,
        w.summary_price
    FROM work_details w
    JOIN cars c
		ON c.id_car = w.id_car
    JOIN clients cl
		ON cl.id_client = w.id_client
    JOIN services s
		ON s.id_service = w.id_service
    JOIN employees e
		ON e.id_employee = w.id_employee
    WHERE w.entry_date BETWEEN start_date AND end_date
    ORDER BY w.entry_date DESC;
$$;

SELECT * FROM get_works_by_date_range('2026-02-01', '2026-02-28');
---------------------------------------------------------------------------------------------------
CREATE OR REPLACE FUNCTION get_car_history(p_id_car INT)
RETURNS TABLE (
    "Дата поступления" TEXT,
    "Услуга" VARCHAR,
    "Примечание к авто" TEXT,
    "Клиент" VARCHAR,
    "Сотрудник" VARCHAR,
    "Статус" BOOLEAN,
    "Итоговая цена" INT)
LANGUAGE plpgsql
AS $$
BEGIN
    CREATE TEMP TABLE temp_result (
        "Дата поступления" TEXT,
        "Услуга" VARCHAR,
        "Примечание к авто" TEXT,
        "Клиент" VARCHAR,
        "Сотрудник" VARCHAR,
        "Статус" BOOLEAN,
        "Итоговая цена" INT) ON COMMIT DROP;

    INSERT INTO temp_result
    SELECT
        to_char(w.entry_date, 'DD.MM.YYYY') AS "Дата поступления",
        s.name,
        c.note,
        cl.last_name || ' ' || cl.name,
        e.last_name || ' ' || COALESCE(e.name, ''),
        w.status,
        w.summary_price
    FROM work_details w
    JOIN services s   ON s.id_service = w.id_service
    JOIN clients cl   ON cl.id_client = w.id_client
    JOIN employees e  ON e.id_employee = w.id_employee
    JOIN cars c       ON c.id_car = w.id_car
    WHERE w.id_car = p_id_car
    ORDER BY w.entry_date DESC;

    RETURN QUERY SELECT * FROM temp_result;
END;
$$;

SELECT * FROM get_car_history(14);

-------------------------------------------------------------------------------------------------------------
CREATE OR REPLACE FUNCTION calculate_summary_price()
RETURNS TRIGGER AS $$
DECLARE
    base_price INT;
    final_price NUMERIC := 0;
    car_complexity NUMERIC := 1.0;
    service_complexity NUMERIC := 1.0;
    master_multiplier NUMERIC := 1.0;
BEGIN
    -- Получаем базовую цену услуги
    SELECT starting_price INTO base_price 
    FROM services WHERE id_service = NEW.id_service;

    IF base_price IS NULL THEN
        NEW.summary_price := 0;
        RETURN NEW;
    END IF;

    final_price := base_price;

    SELECT 
        CASE 
            WHEN manufacturer IN ('BMW', 'M-Benz', 'Audi', 'Lexus', 'Infiniti') THEN 1.5
            WHEN manufacturer IN ('Toyota', 'Honda', 'Mazda', 'KIA', 'Hyundai', 'Volkswagen') THEN 1.0
            ELSE 1.2
        END *
        CASE 
            WHEN note ILIKE '%весь кузов%' OR note ILIKE '%полировка всего%' THEN 1.4
            WHEN note ILIKE '%керамика%' OR note ILIKE '%жидкое стекло%' THEN 1.35
            WHEN note ILIKE '%оклейка%' THEN 1.8
            WHEN note ILIKE '%химчистка%' THEN 1.4
            WHEN note ILIKE '%ремонт сколов%' OR note ILIKE '%фар%' THEN 1.15
            WHEN note ILIKE '%мойка%' THEN 1.0
            ELSE 1.0
        END
    INTO car_complexity
    FROM cars 
    WHERE id_car = NEW.id_car;

    final_price := final_price * car_complexity;

    SELECT 
        CASE 
            WHEN name ILIKE '%полировка%' AND name ILIKE '%кузова%' THEN 1.4
            WHEN name ILIKE '%оклейка%' THEN 1.8
            WHEN name ILIKE '%керамика%' OR name ILIKE '%жидкое стекло%' THEN 1.3
            WHEN name ILIKE '%химчистка%' THEN 1.4
            WHEN name ILIKE '%беспокрасочный ремонт%' THEN 1.15
            ELSE 1.0
        END
    INTO service_complexity
    FROM services 
    WHERE id_service = NEW.id_service;

    final_price := final_price * service_complexity;

    SELECT 
        CASE 
            WHEN job_title = 'Директор' THEN 1.5
            WHEN job_title = 'Мастер-детейлер' THEN 0.9
            WHEN job_title = 'Полировщик' THEN 0.7
            ELSE 0.8
        END
    INTO master_multiplier
    FROM employees 
    WHERE id_employee = NEW.id_employee;

    final_price := final_price * master_multiplier;

    NEW.summary_price := ROUND(final_price)::INT;

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

DROP TRIGGER IF EXISTS trg_calculate_summary_price ON work_details;

CREATE TRIGGER trg_calculate_summary_price
BEFORE INSERT OR UPDATE ON work_details
FOR EACH ROW
EXECUTE FUNCTION calculate_summary_price();

-- Сначала обнуляем старые цены (если нужно пересчитать всё)
UPDATE work_details 
SET summary_price = NULL;

-- Запускаем пересчёт через триггер
UPDATE work_details 
SET id_service = id_service 
WHERE summary_price IS NULL;

SELECT 
    c.manufacturer AS "Бренд авто",
    c.model AS "Модель авто",
    s.name AS "Наименование услуги",
    e.job_title AS Должность,
    w.summary_price AS "Итоговая цена",
    w.status AS Статус
FROM work_details w
JOIN cars c ON c.id_car = w.id_car
JOIN services s ON s.id_service = w.id_service
JOIN employees e ON e.id_employee = w.id_employee
ORDER BY w.summary_price DESC;
------------------------------------------------------------------------------------------------------------
CREATE OR REPLACE FUNCTION fn_cars_bd_protect()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN
    IF EXISTS (
        SELECT 1
        FROM work_details
        WHERE id_car = OLD.id_car
    ) THEN
        RAISE EXCEPTION
            'Нельзя удалить автомобиль id_car=%, так как по нему есть записи в work_details',
            OLD.id_car;
    END IF;

    RETURN OLD;
END;
$$;

CREATE TRIGGER trg_cars_bd
BEFORE DELETE ON cars
FOR EACH ROW
EXECUTE FUNCTION fn_cars_bd_protect();

DELETE FROM cars WHERE id_car = 21;
------------------------------------------------------------------------------------------------------------------
CREATE ROLE director_role;
CREATE ROLE detailer_role;
CREATE ROLE polisher_role;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO director_role;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO director_role;
GRANT USAGE ON SCHEMA public TO director_role;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO detailer_role, polisher_role;

GRANT INSERT ON cars, clients TO detailer_role, polisher_role;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO detailer_role, polisher_role;

GRANT USAGE ON SCHEMA public TO detailer_role, polisher_role;

CREATE USER director WITH PASSWORD 'director' IN ROLE director_role;
CREATE USER detailer WITH PASSWORD 'detailer' IN ROLE detailer_role;
CREATE USER polisher WITH PASSWORD 'polisher' IN ROLE polisher_role;

ALTER USER director SET ROLE director_role;
ALTER USER detailer SET ROLE detailer_role;
ALTER USER polisher SET ROLE polisher_role;

RESET ROLE;

SELECT 
    r.rolname AS grantee,
    t.relname AS table_name,
    pg_catalog.array_to_string(
        array_agg(DISTINCT p.privilege_type), ', '
    ) AS privileges
FROM pg_catalog.pg_class t
JOIN pg_catalog.pg_namespace n ON n.oid = t.relnamespace
LEFT JOIN information_schema.table_privileges p 
       ON p.table_name = t.relname 
      AND p.table_schema = n.nspname
LEFT JOIN pg_catalog.pg_roles r ON r.rolname = p.grantee
WHERE n.nspname = 'public'
  AND t.relkind IN ('r')
  AND r.rolname IN ('director_role', 'detailer_role', 'polisher_role')
GROUP BY r.rolname, t.relname
ORDER BY r.rolname, t.relname;