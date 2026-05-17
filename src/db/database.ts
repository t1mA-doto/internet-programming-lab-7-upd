// PGlite Database Service
import { PGlite } from '@electric-sql/pglite'
import type { Car, Client, Employee, Service, WorkDetails } from '@/types/database'

let db: PGlite | null = null

export async function getDb(): Promise<PGlite> {
  if (!db) {
    db = new PGlite()
    await initializeDatabase()
  }
  return db
}

async function initializeDatabase(): Promise<void> {
  if (!db) return

  await db.exec(`
    CREATE TABLE IF NOT EXISTS cars (
      id_car SERIAL PRIMARY KEY,
      manufacturer VARCHAR(10) NOT NULL,
      model VARCHAR(20) NOT NULL,
      note TEXT
    );

    CREATE TABLE IF NOT EXISTS clients (
      id_client SERIAL PRIMARY KEY,
      last_name VARCHAR(15) NOT NULL,
      name VARCHAR(10) NOT NULL,
      telephone_number TEXT NOT NULL
    );

    CREATE TABLE IF NOT EXISTS services (
      id_service SERIAL PRIMARY KEY,
      name VARCHAR(50) NOT NULL,
      starting_price INT NOT NULL,
      note TEXT
    );

    CREATE TABLE IF NOT EXISTS employees (
      id_employee SERIAL PRIMARY KEY,
      last_name VARCHAR(15) NOT NULL,
      name VARCHAR(10) NOT NULL,
      patronymic VARCHAR(15),
      job_title VARCHAR(20) NOT NULL,
      telephone_number TEXT NOT NULL
    );

    CREATE TABLE IF NOT EXISTS work_details (
      id_service INT NOT NULL,
      id_car INT NOT NULL,
      id_client INT NOT NULL,
      id_employee INT NOT NULL,
      entry_date DATE NOT NULL,
      status BOOLEAN NOT NULL,
      summary_price INT NULL,
      FOREIGN KEY(id_service) REFERENCES services(id_service),
      FOREIGN KEY(id_car) REFERENCES cars(id_car),
      FOREIGN KEY(id_client) REFERENCES clients(id_client),
      FOREIGN KEY(id_employee) REFERENCES employees(id_employee)
    );
  `)

  const { rows } = await db.query('SELECT COUNT(*) as count FROM cars')
  if (Number(rows[0].count) === 0) {
    await seedDatabase()
  }
}

async function seedDatabase(): Promise<void> {
  if (!db) return

  await db.exec(`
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
  `)

  await db.exec(`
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
  `)

  await db.exec(`
    INSERT INTO services (id_service, name, starting_price, note) VALUES
    (1, 'Детейлинг-мойка', 5000, 'Комплексная и углубленная мойка автомобиля'),
    (2, 'Полировка кузова', 10000, 'Обработка лакокрасочного покрытия'),
    (3, 'Защитное покрытие (керамика)', 15000, 'Специальные составы для защиты кузова'),
    (4, 'Химчистка салона', 20000, 'Комплексная очистка интерьера'),
    (5, 'Оклейка антигравийной плёнкой', 10000, 'Защита кузова от сколов'),
    (6, 'Ремонт сколов', 1000, 'Беспокрасочный ремонт царапин');
  `)

  await db.exec(`
    INSERT INTO employees (id_employee, last_name, name, patronymic, job_title, telephone_number) VALUES
    (1, 'Анохин', 'Константин', 'Викторович', 'Директор', '+79148058828'),
    (2, 'Иванов', 'Алексей', '', 'Мастер-детейлер', '+79243809176'),
    (3, 'Петров', 'Дмитрий', '', 'Полировщик', '+79960254129');
  `)

  await db.exec(`
    INSERT INTO work_details (id_service, id_car, id_client, id_employee, entry_date, status, summary_price) VALUES
    (1, 5, 1, 3, '2026-02-13', true, NULL),
    (1, 6, 2, 3, '2026-02-14', true, NULL),
    (1, 14, 3, 3, '2026-02-15', true, NULL),
    (2, 2, 5, 3, '2026-02-18', true, NULL),
    (2, 7, 6, 3, '2026-02-19', true, NULL),
    (3, 20, 12, 1, '2026-03-04', true, NULL),
    (4, 3, 16, 1, '2026-03-17', true, NULL),
    (5, 1, 19, 1, '2026-03-24', true, NULL),
    (5, 10, 20, 2, '2026-03-28', true, NULL),
    (6, 17, 28, 2, '2026-05-01', false, NULL),
    (6, 19, 29, 2, '2026-05-06', false, NULL),
    (6, 30, 30, 1, '2026-05-11', false, NULL);
  `)
}

export async function getCars(): Promise<Car[]> {
  const db = await getDb()
  const { rows } = await db.query<Car>('SELECT * FROM cars ORDER BY id_car')
  return rows
}

export async function getCarById(id: number): Promise<Car | null> {
  const db = await getDb()
  const { rows } = await db.query<Car>('SELECT * FROM cars WHERE id_car = $1', [id])
  return rows[0] || null
}

export async function createCar(car: Omit<Car, 'id_car'>): Promise<Car> {
  const db = await getDb()
  const { rows } = await db.query<Car>(
    'INSERT INTO cars (manufacturer, model, note) VALUES ($1, $2, $3) RETURNING *',
    [car.manufacturer, car.model, car.note]
  )
  return rows[0]
}

export async function updateCar(id: number, car: Omit<Car, 'id_car'>): Promise<Car> {
  const db = await getDb()
  const { rows } = await db.query<Car>(
    'UPDATE cars SET manufacturer = $1, model = $2, note = $3 WHERE id_car = $4 RETURNING *',
    [car.manufacturer, car.model, car.note, id]
  )
  return rows[0]
}

export async function deleteCar(id: number): Promise<void> {
  const db = await getDb()
  await db.query('DELETE FROM cars WHERE id_car = $1', [id])
}

export async function getClients(): Promise<Client[]> {
  const db = await getDb()
  const { rows } = await db.query<Client>('SELECT * FROM clients ORDER BY id_client')
  return rows
}

export async function getClientById(id: number): Promise<Client | null> {
  const db = await getDb()
  const { rows } = await db.query<Client>('SELECT * FROM clients WHERE id_client = $1', [id])
  return rows[0] || null
}

export async function createClient(client: Omit<Client, 'id_client'>): Promise<Client> {
  const db = await getDb()
  const { rows } = await db.query<Client>(
    'INSERT INTO clients (last_name, name, telephone_number) VALUES ($1, $2, $3) RETURNING *',
    [client.last_name, client.name, client.telephone_number]
  )
  return rows[0]
}

export async function updateClient(id: number, client: Omit<Client, 'id_client'>): Promise<Client> {
  const db = await getDb()
  const { rows } = await db.query<Client>(
    'UPDATE clients SET last_name = $1, name = $2, telephone_number = $3 WHERE id_client = $4 RETURNING *',
    [client.last_name, client.name, client.telephone_number, id]
  )
  return rows[0]
}

export async function deleteClient(id: number): Promise<void> {
  const db = await getDb()
  await db.query('DELETE FROM clients WHERE id_client = $1', [id])
}

export async function getEmployees(): Promise<Employee[]> {
  const db = await getDb()
  const { rows } = await db.query<Employee>('SELECT * FROM employees ORDER BY id_employee')
  return rows
}

export async function getEmployeeById(id: number): Promise<Employee | null> {
  const db = await getDb()
  const { rows } = await db.query<Employee>('SELECT * FROM employees WHERE id_employee = $1', [id])
  return rows[0] || null
}

export async function createEmployee(employee: Omit<Employee, 'id_employee'>): Promise<Employee> {
  const db = await getDb()
  const { rows } = await db.query<Employee>(
    'INSERT INTO employees (last_name, name, patronymic, job_title, telephone_number) VALUES ($1, $2, $3, $4, $5) RETURNING *',
    [employee.last_name, employee.name, employee.patronymic, employee.job_title, employee.telephone_number]
  )
  return rows[0]
}

export async function updateEmployee(id: number, employee: Omit<Employee, 'id_employee'>): Promise<Employee> {
  const db = await getDb()
  const { rows } = await db.query<Employee>(
    'UPDATE employees SET last_name = $1, name = $2, patronymic = $3, job_title = $4, telephone_number = $5 WHERE id_employee = $6 RETURNING *',
    [employee.last_name, employee.name, employee.patronymic, employee.job_title, employee.telephone_number, id]
  )
  return rows[0]
}

export async function deleteEmployee(id: number): Promise<void> {
  const db = await getDb()
  await db.query('DELETE FROM employees WHERE id_employee = $1', [id])
}

export async function getServices(): Promise<Service[]> {
  const db = await getDb()
  const { rows } = await db.query<Service>('SELECT * FROM services ORDER BY id_service')
  return rows
}

export async function getServiceById(id: number): Promise<Service | null> {
  const db = await getDb()
  const { rows } = await db.query<Service>('SELECT * FROM services WHERE id_service = $1', [id])
  return rows[0] || null
}

export async function createService(service: Omit<Service, 'id_service'>): Promise<Service> {
  const db = await getDb()
  const { rows } = await db.query<Service>(
    'INSERT INTO services (name, starting_price, note) VALUES ($1, $2, $3) RETURNING *',
    [service.name, service.starting_price, service.note]
  )
  return rows[0]
}

export async function updateService(id: number, service: Omit<Service, 'id_service'>): Promise<Service> {
  const db = await getDb()
  const { rows } = await db.query<Service>(
    'UPDATE services SET name = $1, starting_price = $2, note = $3 WHERE id_service = $4 RETURNING *',
    [service.name, service.starting_price, service.note, id]
  )
  return rows[0]
}

export async function deleteService(id: number): Promise<void> {
  const db = await getDb()
  await db.query('DELETE FROM services WHERE id_service = $1', [id])
}

export async function getWorkDetails(): Promise<any[]> {
  const db = await getDb()
  const { rows } = await db.query(`
    SELECT 
      wd.*,
      c.manufacturer || ' ' || c.model as car_name,
      cl.last_name || ' ' || cl.name as client_name,
      e.last_name || ' ' || e.name as employee_name,
      s.name as service_name,
      s.starting_price
    FROM work_details wd
    JOIN cars c ON wd.id_car = c.id_car
    JOIN clients cl ON wd.id_client = cl.id_client
    JOIN employees e ON wd.id_employee = e.id_employee
    JOIN services s ON wd.id_service = s.id_service
    ORDER BY wd.entry_date DESC
  `)
  return rows
}

export async function createWorkDetails(data: {
  id_service: number
  id_car: number
  id_client: number
  id_employee: number
  entry_date: string
  status: boolean
  summary_price: number | null
}): Promise<any> {
  const db = await getDb()
  const { rows } = await db.query(
    'INSERT INTO work_details (id_service, id_car, id_client, id_employee, entry_date, status, summary_price) VALUES ($1, $2, $3, $4, $5, $6, $7) RETURNING *',
    [data.id_service, data.id_car, data.id_client, data.id_employee, data.entry_date, data.status, data.summary_price]
  )
  return rows[0]
}

export async function updateWorkDetails(
  id: number,
  data: {
    id_service: number
    id_car: number
    id_client: number
    id_employee: number
    entry_date: string
    status: boolean
    summary_price: number | null
  }
): Promise<any> {
  const db = await getDb()
  const { rows } = await db.query(
    'UPDATE work_details SET id_service = $1, id_car = $2, id_client = $3, id_employee = $4, entry_date = $5, status = $6, summary_price = $7 WHERE id_car = $2 AND id_client = $3 AND id_service = $1 RETURNING *',
    [data.id_service, data.id_car, data.id_client, data.id_employee, data.entry_date, data.status, data.summary_price]
  )
  return rows[0]
}

export async function deleteWorkDetails(id_car: number, id_client: number, id_service: number): Promise<void> {
  const db = await getDb()
  await db.query(
    'DELETE FROM work_details WHERE id_car = $1 AND id_client = $2 AND id_service = $3',
    [id_car, id_client, id_service]
  )
}
