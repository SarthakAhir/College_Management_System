CREATE DATABASE jdcollege;

USE jdcollege;

CREATE TABLE users (
  id INT AUTO_INCREMENT PRIMARY KEY,
  role VARCHAR(50),
  username VARCHAR(100),
  password VARCHAR(100)
);

INSERT INTO users (role, username, password) 
VALUES ('student', 'shyam', '1234'),
       ('admin', 'admin', 'admin123');

CREATE TABLE students (
   id INT AUTO_INCREMENT PRIMARY KEY,
   name VARCHAR(100),
   roll_no INT,
   batch VARCHAR(50),
   course VARCHAR(50),
   branch VARCHAR(100),
   semester VARCHAR(50),
   section VARCHAR(10),
   attendance INT
);

SELECT * FROM students;
-- Example: Shyam ke 2 records delete karo (sirf ek bacha rahega)
DELETE FROM students 
WHERE name = 'Shyam' 
ORDER BY id DESC 
LIMIT 2;

CREATE TABLE submissions (
  id INT AUTO_INCREMENT PRIMARY KEY,
  student_id INT,
  assignment_title VARCHAR(255),
  course VARCHAR(255),
  file_name VARCHAR(255),
  file_path VARCHAR(255),
  status ENUM('Pending','Submitted','Late','Completed') DEFAULT 'Pending',
  submitted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE notifications (
    id INT AUTO_INCREMENT PRIMARY KEY,
    recipient VARCHAR(50) NOT NULL,  -- hod / faculty / student / all
    title VARCHAR(255) NOT NULL,
    message TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Student submissions
CREATE TABLE submissions (
  id INT AUTO_INCREMENT PRIMARY KEY,
  student_id INT,
  assignment VARCHAR(255),
  status VARCHAR(50),
  submitted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Notifications for Faculty & HOD
CREATE TABLE notifications (
  id INT AUTO_INCREMENT PRIMARY KEY,
  role ENUM('faculty','hod'),
  student_id INT,
  assignment VARCHAR(255),
  message VARCHAR(255),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Student Assignments Table
CREATE TABLE assignment_submissions (
   id INT AUTO_INCREMENT PRIMARY KEY,
   student_id INT,
   assignment VARCHAR(255),
   status VARCHAR(50),
   submitted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Notifications Table
CREATE TABLE notifications (
   id INT AUTO_INCREMENT PRIMARY KEY,
   role ENUM('faculty','hod'),
   student_id INT,
   assignment VARCHAR(255),
   message VARCHAR(255),
   created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

SELECT * FROM notifications;
SELECT * FROM students;


