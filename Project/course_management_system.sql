CREATE DATABASE course_management_system;
USE course_management_system;
SHOW DATABASES;
USE course_management_system;


CREATE TABLE users(
user_id int AUTO_INCREMENT PRIMARY KEY,
name varchar(100) NOT NULL,
email varchar(100) NOT NULL UNIQUE,
password varchar(255) NOT NULL,
phone varchar(15),
designation varchar(100),
role enum('ADMIN','STAFF') NOT NULL,
status enum('ACTIVE','INACTIVE')DEFAULT 'ACTIVE'
);

CREATE TABLE courses(
course_id int auto_increment primary key,
course_name varchar(150) NOT NULL,
description text,
start_date Date,
end_date Date,
total_planned_hours decimal(8,2),
status ENUM('PLANNED', 'ACTIVE', 'COMPLETED', 'INACTIVE')
);

CREATE TABLE modules(
module_id int auto_increment primary key,
course_id int not null,
module_name varchar(150) not null,
description text,
planned_hours decimal(8,2),
status enum('PLANNED','ACTIVE','COMPLETED'),
UNIQUE(course_id,module_id),
 FOREIGN KEY (course_id)
        REFERENCES courses(course_id)
);

CREATE TABLE schedules(
schedule_id int auto_increment primary key,
course_id int not null,
module_id int not null,
staff_id int not null,
schedule_date date not null,
start_time time not null,
end_time time not null,
session_type enum('LECTURE','LAB'),
topic varchar(255),
status enum('SCHEDULED','COMPLETED','CANCELLED') DEFAULT 'SCHEDULED',
created_by int NOT NULL,
created_at timestamp DEFAULT CURRENT_TIMESTAMP,
FOREIGN KEY (course_id)
	REFERENCES courses(course_id),
FOREIGN KEY (module_id)
	REFERENCES modules(module_id),
FOREIGN KEY (staff_id) 
  REFERENCES users(user_id),
  FOREIGN KEY(created_by)
	references users(user_id)
  );
  
  CREATE TABLE teaching_logs(
  log_id int auto_increment primary key,
  schedule_id int not null,
  staff_id int not null,
  topics_covered text not null,
  actual_start_time time not null,
  actual_end_time time not null,
  hours_completed decimal (5,2)not null,
  remarks text,
  status enum('PENDING','APPROVED','REJECTED') DEFAULT 'PENDING',
  reviewed_by int,
  rejection_reason text,
  reviewed_at timestamp null,
  submitted_at timestamp DEFAULT current_timestamp,
  updated_at timestamp default current_timestamp on update current_timestamp,
  FOREIGN KEY (schedule_id)
	REFERENCES schedules(schedule_id),
      FOREIGN KEY (staff_id)
	REFERENCES users(user_id),
          FOREIGN KEY (reviewed_by)
	REFERENCES users(user_id)
  );
    
    SHOW TABLES;
    DESC courses;
    
 USE course_management_system;

INSERT INTO users
(name, email, password, phone, designation, role, status)
VALUES
('Amit Sharma', 'amit@gmail.com', 'admin123',
 '9876543210', 'System Administrator', 'ADMIN', 'ACTIVE'),

('Priya Patil', 'priya@gmail.com', 'priya123',
 '9876543211', 'Course Coordinator', 'STAFF', 'ACTIVE'),

('Rahul Deshmukh', 'rahul@gmail.com', 'rahul123',
 '9876543212', 'Java Trainer', 'STAFF', 'ACTIVE'),

('Sneha Kulkarni', 'sneha@gmail.com', 'sneha123',
 '9876543213', 'Python Trainer', 'STAFF', 'ACTIVE'),

('Rohan Joshi', 'rohan@gmail.com', 'rohan123',
 '9876543214', 'Web Development Trainer', 'STAFF', 'ACTIVE');
 
 USE course_management_system;

INSERT INTO courses
(course_name, description, start_date, end_date, total_planned_hours, status)
VALUES
('MERN Stack Development',
 'Full Stack Web Development using MongoDB, Express, React and Node.js',
 '2026-01-05', '2026-03-05', 120.00, 'ACTIVE'),

('Java Programming',
 'Core Java, OOP concepts, Collections and JDBC',
 '2026-01-10', '2026-02-28', 100.00, 'ACTIVE'),

('Python Programming',
 'Python fundamentals, OOP, libraries and application development',
 '2026-02-01', '2026-03-31', 90.00, 'PLANNED'),

('Data Science',
 'Data analysis, visualization, statistics and machine learning',
 '2026-02-10', '2026-05-10', 150.00, 'PLANNED'),

('Database Management System',
 'SQL, MySQL, normalization, joins and database concepts',
 '2026-01-15', '2026-03-15', 80.00, 'COMPLETED');
 
 USE course_management_system;

INSERT INTO modules
(course_id, module_name, description, planned_hours, status)
VALUES
-- MERN Stack Development (course_id = 1)
(1, 'HTML and CSS',
 'Introduction to HTML, CSS and responsive web design',
 20.00, 'COMPLETED'),

(1, 'JavaScript',
 'JavaScript fundamentals, ES6 and DOM manipulation',
 25.00, 'ACTIVE'),

-- Java Programming (course_id = 2)
(2, 'Core Java',
 'Java basics, data types, loops and methods',
 25.00, 'ACTIVE'),

(2, 'Object Oriented Programming',
 'Classes, objects, inheritance, polymorphism and abstraction',
 30.00, 'PLANNED'),

-- Python Programming (course_id = 3)
(3, 'Python Basics',
 'Variables, operators, conditions, loops and functions',
 20.00, 'PLANNED'),

(3, 'Python OOP',
 'Classes, objects, inheritance and polymorphism',
 25.00, 'PLANNED'),

-- Data Science (course_id = 4)
(4, 'Statistics',
 'Descriptive statistics and probability',
 30.00, 'PLANNED'),

(4, 'Machine Learning',
 'Regression, classification and clustering algorithms',
 50.00, 'PLANNED'),

-- Database Management System (course_id = 5)
(5, 'SQL Fundamentals',
 'SQL queries, joins and aggregate functions',
 20.00, 'COMPLETED'),

(5, 'Database Normalization',
 'Functional dependencies and normalization forms',
 15.00, 'COMPLETED');
    
    