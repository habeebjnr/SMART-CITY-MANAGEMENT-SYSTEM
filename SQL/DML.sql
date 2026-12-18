-- ===========================
-- 1. Departments
-- ===========================

INSERT INTO departments 
(department_name, manager_name, contact_email)
VALUES
('Transportation Department', 'Ahmed Hassan', 'transport@smartcity.com'),
('Energy Department', 'Sara Mohammed', 'energy@smartcity.com'),
('Waste Management Department', 'John Smith', 'waste@smartcity.com'),
('Public Safety Department', 'David Wilson', 'safety@smartcity.com'),
('Environmental Department', 'Maria Brown', 'environment@smartcity.com');


-- ===========================
-- 2. Locations
-- ===========================

INSERT INTO locations
(area_name, district, population)
VALUES
('Central City', 'North District', 120000),
('Green Valley', 'East District', 85000),
('Lakeside Area', 'South District', 65000),
('Industrial Zone', 'West District', 50000),
('University Area', 'Central District', 70000);


-- ===========================
-- 3. Citizens
-- ===========================

INSERT INTO citizens
(first_name, last_name, date_of_birth, phone, email, address, location_id)
VALUES
('Ali','Yilmaz','1998-03-15','555100001','ali@gmail.com','Central City',1),
('Sara','Ahmed','2000-07-22','555100002','sara@gmail.com','Green Valley',2),
('Michael','Brown','1995-11-05','555100003','michael@gmail.com','Lakeside Area',3),
('Fatima','Ibrahim','1999-01-18','555100004','fatima@gmail.com','Industrial Zone',4),
('Daniel','Smith','1997-09-30','555100005','daniel@gmail.com','University Area',5),
('Aisha','Musa','2001-04-12','555100006','aisha@gmail.com','Central City',1),
('John','Lee','1996-12-25','555100007','john@gmail.com','Green Valley',2),
('Emma','Clark','2002-06-10','555100008','emma@gmail.com','Lakeside Area',3);


-- ===========================
-- 4. Employees
-- ===========================

INSERT INTO employees
(first_name, last_name, position, salary, hire_date, department_id)
VALUES
('Robert','King','Traffic Engineer',5500,'2022-01-15',1),
('Linda','White','Energy Analyst',6000,'2021-05-20',2),
('James','Taylor','Waste Supervisor',4500,'2023-03-10',3),
('Sophia','Martin','Safety Officer',5000,'2020-08-12',4),
('William','Davis','Environmental Specialist',5200,'2022-11-01',5);


-- ===========================
-- 5. Smart Services
-- ===========================

INSERT INTO smart_services
(service_name, service_type, status, location_id, department_id, installation_date)
VALUES
('Smart Traffic Lights','Traffic Control','Active',1,1,'2024-01-10'),
('Smart Parking System','Parking Management','Active',5,1,'2024-02-15'),
('Solar Energy Monitoring','Energy Management','Active',2,2,'2023-06-20'),
('Smart Waste Collection','Waste Management','Maintenance',3,3,'2024-03-12'),
('Public Security Cameras','Security','Active',1,4,'2023-09-05'),
('Air Quality Monitoring','Environmental','Active',4,5,'2024-04-01');


-- ===========================
-- 6. Complaints
-- ===========================

INSERT INTO complaints
(citizen_id, service_id, complaint_date, description, status)
VALUES
(1,1,'2026-01-10','Traffic light malfunction','Resolved'),
(2,3,'2026-02-05','Energy meter showing incorrect data','In Progress'),
(3,4,'2026-02-15','Waste collection delay','Pending'),
(4,6,'2026-03-01','Air quality sensor issue','Resolved'),
(5,2,'2026-03-10','Parking system not working','Pending'),
(6,1,'2026-03-15','Traffic congestion problem','In Progress');


-- ===========================
-- 7. Transportation
-- ===========================

INSERT INTO transportation
(location_id, transport_type, number_of_vehicles, traffic_status)
VALUES
(1,'Bus',120,'High'),
(2,'Taxi',80,'Medium'),
(3,'Electric Bus',50,'Low'),
(4,'Train',30,'Medium'),
(5,'Metro',60,'High');


-- ===========================
-- 8. Energy Usage
-- ===========================

INSERT INTO energy_usage
(location_id, usage_date, energy_consumption, renewable_energy)
VALUES
(1,'2026-01-01',8500,2500),
(2,'2026-01-02',6200,3100),
(3,'2026-01-03',4500,1800),
(4,'2026-01-04',9000,2000),
(5,'2026-01-05',7000,3500);
