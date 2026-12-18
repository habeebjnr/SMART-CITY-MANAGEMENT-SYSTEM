-- 1. Departments
-- ===========================

CREATE TABLE Departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE,
    manager_name VARCHAR(100) NOT NULL,
    contact_email VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ===========================
-- 2. Locations
-- ===========================

CREATE TABLE Locations (
    location_id SERIAL PRIMARY KEY,
    area_name VARCHAR(100) NOT NULL,
    district VARCHAR(100) NOT NULL,
    population INTEGER CHECK (population >= 0),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ===========================
-- 3. Citizens
-- ===========================

CREATE TABLE Citizens (
    citizen_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    date_of_birth DATE NOT NULL,
    phone VARCHAR(20) UNIQUE,
    email VARCHAR(100) UNIQUE,
    address TEXT,
    location_id INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_citizen_location
        FOREIGN KEY (location_id)
        REFERENCES Locations(location_id)
        ON DELETE SET NULL
);

-- ===========================
-- 4. Employees
-- ===========================

CREATE TABLE Employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    position VARCHAR(100) NOT NULL,
    salary NUMERIC(10,2) CHECK (salary >= 0),
    hire_date DATE DEFAULT CURRENT_DATE,
    department_id INTEGER NOT NULL,

    CONSTRAINT fk_employee_department
        FOREIGN KEY (department_id)
        REFERENCES Departments(department_id)
        ON DELETE CASCADE
);

-- ===========================
-- 5. Smart Services
-- ===========================

CREATE TABLE Smart_Services (
    service_id SERIAL PRIMARY KEY,
    service_name VARCHAR(100) NOT NULL,
    service_type VARCHAR(100) NOT NULL,
    status VARCHAR(20) DEFAULT 'Active'
        CHECK (status IN ('Active','Inactive','Maintenance')),
    location_id INTEGER NOT NULL,
    department_id INTEGER NOT NULL,
    installation_date DATE,

    CONSTRAINT fk_service_location
        FOREIGN KEY (location_id)
        REFERENCES Locations(location_id)
        ON DELETE CASCADE,

    CONSTRAINT fk_service_department
        FOREIGN KEY (department_id)
        REFERENCES Departments(department_id)
        ON DELETE CASCADE
);

-- ===========================
-- 6. Complaints
-- ===========================

CREATE TABLE Complaints (
    complaint_id SERIAL PRIMARY KEY,
    citizen_id INTEGER NOT NULL,
    service_id INTEGER NOT NULL,
    complaint_date DATE DEFAULT CURRENT_DATE,
    description TEXT NOT NULL,
    status VARCHAR(20) DEFAULT 'Pending'
        CHECK (status IN ('Pending','In Progress','Resolved')),

    CONSTRAINT fk_complaint_citizen
        FOREIGN KEY (citizen_id)
        REFERENCES Citizens(citizen_id)
        ON DELETE CASCADE,

    CONSTRAINT fk_complaint_service
        FOREIGN KEY (service_id)
        REFERENCES Smart_Services(service_id)
        ON DELETE CASCADE
);

-- ===========================
-- 7. Transportation
-- ===========================

CREATE TABLE Transportation (
    transport_id SERIAL PRIMARY KEY,
    location_id INTEGER NOT NULL,
    transport_type VARCHAR(50) NOT NULL,
    number_of_vehicles INTEGER CHECK (number_of_vehicles >= 0),
    traffic_status VARCHAR(20)
        CHECK (traffic_status IN ('Low','Medium','High')),
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_transport_location
        FOREIGN KEY (location_id)
        REFERENCES Locations(location_id)
        ON DELETE CASCADE
);

-- ===========================
-- 8. Energy Usage
-- ===========================

CREATE TABLE Energy_Usage (
    energy_id SERIAL PRIMARY KEY,
    location_id INTEGER NOT NULL,
    usage_date DATE DEFAULT CURRENT_DATE,
    energy_consumption NUMERIC(10,2)
        CHECK (energy_consumption >= 0),
    renewable_energy NUMERIC(10,2)
        CHECK (renewable_energy >= 0),

    CONSTRAINT fk_energy_location
        FOREIGN KEY (location_id)
        REFERENCES Locations(location_id)
        ON DELETE CASCADE
);
