-- Demo only: running this script deletes and recreates GymRegistrationDB.
/* -----------------------------------------------------
   CREATE DATABASE
------------------------------------------------------*/
DROP DATABASE IF EXISTS GymRegistrationDB;
CREATE DATABASE GymRegistrationDB;
USE GymRegistrationDB;

/* -----------------------------------------------------
   TABLE: Location
------------------------------------------------------*/
CREATE TABLE Location (
    location_id    INT AUTO_INCREMENT PRIMARY KEY,
    name           VARCHAR(100) NOT NULL,
    address        VARCHAR(255),
    contact_phone  VARCHAR(20)
);

/* -----------------------------------------------------
   TABLE: MembershipPlan
------------------------------------------------------*/
CREATE TABLE MembershipPlan (
    plan_id         INT AUTO_INCREMENT PRIMARY KEY,
    plan_name       VARCHAR(100) NOT NULL,
    duration_months INT NOT NULL,
    price           DECIMAL(8,2) NOT NULL,
    promo_name      VARCHAR(100),
    promo_discount_percent DECIMAL(5,2) DEFAULT 0
);

/* -----------------------------------------------------
   TABLE: Member
------------------------------------------------------*/
CREATE TABLE Member (
    member_id    INT AUTO_INCREMENT PRIMARY KEY,
    name         VARCHAR(100) NOT NULL,
    email        VARCHAR(100) UNIQUE,
    phone        VARCHAR(20),
    gender       ENUM('M','F','Other'),
    date_of_birth DATE,
    sign_date    DATE NOT NULL,
    location_id  INT,
    FOREIGN KEY (location_id) REFERENCES Location(location_id)
);

/* -----------------------------------------------------
   TABLE: MemberInfo   (Member + Plan + Dates)
------------------------------------------------------*/
CREATE TABLE MemberInfo (
    member_info_id INT AUTO_INCREMENT PRIMARY KEY,
    member_id      INT NOT NULL,
    plan_id        INT NOT NULL,
    start_date     DATE NOT NULL,
    end_date       DATE NOT NULL,
    status         ENUM('Active','Paused','Cancelled','Expired') NOT NULL,
    FOREIGN KEY (member_id) REFERENCES Member(member_id),
    FOREIGN KEY (plan_id)   REFERENCES MembershipPlan(plan_id)
);

/* -----------------------------------------------------
   TABLE: Trainer
------------------------------------------------------*/
CREATE TABLE Trainer (
    trainer_id     INT AUTO_INCREMENT PRIMARY KEY,
    first_name     VARCHAR(50) NOT NULL,
    last_name      VARCHAR(50) NOT NULL,
    specialization VARCHAR(100),
    email          VARCHAR(100),
    phone          VARCHAR(20)
);

/* -----------------------------------------------------
   TABLE: Class   (Class & Trainer combined)
------------------------------------------------------*/
CREATE TABLE Class (
    class_id      INT AUTO_INCREMENT PRIMARY KEY,
    class_name    VARCHAR(100) NOT NULL,
    location_id   INT NOT NULL,
    trainer_id    INT NOT NULL,
    capacity      INT NOT NULL,
    schedule_day  ENUM('Mon','Tue','Wed','Thu','Fri','Sat','Sun'),
    start_time    TIME,
    end_time      TIME,
    is_active     TINYINT(1) DEFAULT 1,
    FOREIGN KEY (location_id) REFERENCES Location(location_id),
    FOREIGN KEY (trainer_id) REFERENCES Trainer(trainer_id)
);

/* -----------------------------------------------------
   TABLE: ClassRegistration
------------------------------------------------------*/
CREATE TABLE ClassRegistration (
    registration_id   INT AUTO_INCREMENT PRIMARY KEY,
    class_id          INT NOT NULL,
    member_id         INT NOT NULL,
    registration_date DATE NOT NULL,
    status            ENUM('Booked','Attended','Cancelled','NoShow') DEFAULT 'Booked',
    FOREIGN KEY (class_id)  REFERENCES Class(class_id),
    FOREIGN KEY (member_id) REFERENCES Member(member_id)
);

/* -----------------------------------------------------
   TABLE: Transactions
------------------------------------------------------*/
CREATE TABLE Transactions (
    transaction_id   INT AUTO_INCREMENT PRIMARY KEY,
    member_id        INT NOT NULL,
    transaction_date DATE NOT NULL,
    amount           DECIMAL(8,2) NOT NULL,
    payment_method   ENUM('Cash','Card','Online') NOT NULL,
    plan_id          INT,
    promo_name       VARCHAR(100),
    FOREIGN KEY (member_id) REFERENCES Member(member_id),
    FOREIGN KEY (plan_id)   REFERENCES MembershipPlan(plan_id)
);

/* -----------------------------------------------------
   INSERT SAMPLE DATA
------------------------------------------------------*/

/* Locations */
INSERT INTO Location (name, address, contact_phone) VALUES
('Downtown Gym', '100 Main St', '713-111-1111'),
('Westside Gym', '200 West Ave', '713-222-2222');

/* Membership Plans */
INSERT INTO MembershipPlan (plan_name, duration_months, price, promo_name, promo_discount_percent) VALUES
('Basic Monthly',     1, 29.99, NULL, 0),
('Premium Monthly',   1, 49.99, 'NEWYEAR10', 10),
('Annual Unlimited', 12, 399.99, 'SAVE20', 20);

/* Members */
INSERT INTO Member (name, email, phone, gender, date_of_birth, sign_date, location_id) VALUES
('Malik Brooks',   'malik@example.com', '713-555-0101', 'M', '2002-05-10', CURDATE(), 1),
('Sara Lopez',     'sara@example.com',  '713-555-0202', 'F', '1999-09-21', CURDATE(), 1),
('John Kim',       'john@example.com',  '713-555-0303', 'M', '1995-03-15', CURDATE(), 2),
('Lina Patel',     'lina@example.com',  '713-555-0404', 'F', '1998-12-01', CURDATE(), 2);

/* MemberInfo (memberships) */
INSERT INTO MemberInfo (member_id, plan_id, start_date, end_date, status) VALUES
(1, 2, CURDATE(), DATE_ADD(CURDATE(), INTERVAL 1 MONTH), 'Active'),
(2, 1, CURDATE(), DATE_ADD(CURDATE(), INTERVAL 1 MONTH), 'Active'),
(3, 3, CURDATE(), DATE_ADD(CURDATE(), INTERVAL 12 MONTH), 'Active'),
(4, 1, CURDATE(), DATE_ADD(CURDATE(), INTERVAL 1 MONTH), 'Paused');

/* Trainers */
INSERT INTO Trainer (first_name, last_name, specialization, email, phone) VALUES
('Maria', 'Gonzalez', 'Yoga',    'maria.trainer@example.com', '713-555-1001'),
('David', 'Nguyen',   'HIIT',    'david.trainer@example.com', '713-555-1002'),
('Omar',  'Smith',    'Pilates', 'omar.trainer@example.com',  '713-555-1003');

/* Classes */
INSERT INTO Class (class_name, location_id, trainer_id, capacity, schedule_day, start_time, end_time) VALUES
('Morning Yoga', 1, 1, 10, 'Mon', '08:00:00', '09:00:00'),
('Evening HIIT', 1, 2, 12, 'Wed', '18:00:00', '19:00:00'),
('Pilates Core', 2, 3,  8, 'Fri', '17:00:00', '18:00:00');

/* Class Registrations */
INSERT INTO ClassRegistration (class_id, member_id, registration_date, status) VALUES
(1, 1, CURDATE(), 'Booked'),
(1, 2, CURDATE(), 'Booked'),
(2, 1, CURDATE(), 'Booked'),
(2, 3, CURDATE(), 'Booked'),
(2, 4, CURDATE(), 'Booked'),
(3, 3, CURDATE(), 'Booked');

/* Transactions */
INSERT INTO Transactions (member_id, transaction_date, amount, payment_method, plan_id, promo_name) VALUES
(1, CURDATE(), 49.99,  'Card',  2, 'NEWYEAR10'),
(2, CURDATE(), 29.99,  'Online',1, NULL),
(3, CURDATE(), 399.99, 'Card',  3, 'SAVE20'),
(4, CURDATE(), 29.99,  'Cash',  1, NULL);

/* -----------------------------------------------------
   DATABASE QUESTIONS — DEMO QUERIES
------------------------------------------------------*/

-- Q1: Track class capacity
SELECT 
    c.class_id,
    c.class_name,
    c.capacity,
    COUNT(cr.registration_id) AS enrolled_count,
    CASE 
        WHEN COUNT(cr.registration_id) > c.capacity THEN 'Overbooked'
        WHEN COUNT(cr.registration_id) = c.capacity THEN 'Full'
        ELSE 'Spots Available'
    END AS capacity_status
FROM Class AS c
LEFT JOIN ClassRegistration AS cr 
    ON c.class_id = cr.class_id
    AND cr.status IN ('Booked', 'Attended')
GROUP BY c.class_id, c.class_name, c.capacity;

-- Q2: Group members enrolled in each class
SELECT
    c.class_name,
    m.member_id,
    m.name AS member_name,
    m.email
FROM ClassRegistration cr
JOIN Class c ON cr.class_id = c.class_id
JOIN Member m ON cr.member_id = m.member_id
ORDER BY c.class_name, m.name;

-- Q3: Organize members by membership plan
SELECT
    p.plan_name,
    m.member_id,
    m.name AS member_name,
    mi.status,
    mi.start_date,
    mi.end_date
FROM MemberInfo mi
JOIN Member m ON mi.member_id = m.member_id
JOIN MembershipPlan p ON mi.plan_id = p.plan_id
ORDER BY p.plan_name, m.name;

-- Q4: Track promo usage
SELECT
    p.plan_name,
    t.promo_name,
    COUNT(t.transaction_id) AS times_used,
    SUM(t.amount) AS total_revenue
FROM Transactions t
JOIN MembershipPlan p ON t.plan_id = p.plan_id
WHERE t.promo_name IS NOT NULL
GROUP BY p.plan_name, t.promo_name;

-- Q5: Trainer pulls roster
SELECT
    c.class_name,
    CONCAT(tr.first_name,' ',tr.last_name) AS trainer,
    m.name AS member_name,
    m.email,
    m.phone
FROM Class c
JOIN Trainer tr ON c.trainer_id = tr.trainer_id
JOIN ClassRegistration cr ON c.class_id = cr.class_id
JOIN Member m ON cr.member_id = m.member_id
ORDER BY c.class_name, m.name;

-- Q6: Group size per class
SELECT
    c.class_name,
    COUNT(cr.member_id) AS member_count
FROM Class c
LEFT JOIN ClassRegistration cr ON c.class_id = cr.class_id
    AND cr.status IN ('Booked', 'Attended')
GROUP BY c.class_id, c.class_name
ORDER BY member_count DESC;
