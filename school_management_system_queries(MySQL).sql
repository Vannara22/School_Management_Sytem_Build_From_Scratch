create database school_management_system;
use school_management_system;

CREATE TABLE USERS (
    user_id INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(100),
    password_hash VARCHAR(255),
    role VARCHAR(50),
    email VARCHAR(100),
    status VARCHAR(50),
    created_at DATETIME
);

CREATE TABLE TEACHERS (
    teacher_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(100),
    specialization VARCHAR(100),
    phone_number VARCHAR(20),
    hire_date DATE,
    FOREIGN KEY (user_id) REFERENCES USERS(user_id)
);

CREATE TABLE COURSES (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(100),
    description TEXT,
    credits INT
);

CREATE TABLE CLASSES (
    class_id INT PRIMARY KEY AUTO_INCREMENT,
    course_id INT,
    teacher_id INT,
    grade_level VARCHAR(50),
    academic_year VARCHAR(20),
    semester VARCHAR(20),
    room_number VARCHAR(20),
    FOREIGN KEY (course_id) REFERENCES COURSES(course_id),
    FOREIGN KEY (teacher_id) REFERENCES TEACHERS(teacher_id)
);

CREATE TABLE PARENTS (
    parent_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    phone_number VARCHAR(20),
    email VARCHAR(100),
    relationship_to_student VARCHAR(50),
    FOREIGN KEY (user_id) REFERENCES USERS(user_id)
);

CREATE TABLE STUDENTS (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,
    parent_id INT,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    gender VARCHAR(10),
    date_of_birth DATE,
    medical_info TEXT,
    special_needs TEXT,
    FOREIGN KEY (user_id) REFERENCES USERS(user_id),
    FOREIGN KEY (parent_id) REFERENCES PARENTS(parent_id)
);

CREATE TABLE ENROLLMENTS (
    enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    class_id INT,
    document_path VARCHAR(255),
    enrollment_date DATE,
    enrollment_status VARCHAR(50),
    FOREIGN KEY (student_id) REFERENCES STUDENTS(student_id),
    FOREIGN KEY (class_id) REFERENCES CLASSES(class_id)
);

CREATE TABLE GRADES (
    grade_id INT PRIMARY KEY AUTO_INCREMENT,
    enrollment_id INT,
    grade_type VARCHAR(50),
    score FLOAT,
    term VARCHAR(50),
    comments TEXT,
    FOREIGN KEY (enrollment_id) REFERENCES ENROLLMENTS(enrollment_id)
);

CREATE TABLE ATTENDANCE (
    attendance_id INT PRIMARY KEY AUTO_INCREMENT,
    enrollment_id INT,
    date DATE,
    status VARCHAR(50),
    remarks TEXT,
    FOREIGN KEY (enrollment_id) REFERENCES ENROLLMENTS(enrollment_id)
);

CREATE TABLE EXTRACURRICULAR_ACTIVITIES (
    activity_id INT PRIMARY KEY AUTO_INCREMENT,
    teacher_id INT,
    activity_name VARCHAR(100),
    type VARCHAR(50),
    duration INT,
    FOREIGN KEY (teacher_id) REFERENCES TEACHERS(teacher_id)
);

-- FIXED (Composite Primary Key)
CREATE TABLE STUDENT_ACTIVITIES (
    student_id INT,
    activity_id INT,
    role VARCHAR(50),
    achievements TEXT,
    PRIMARY KEY (student_id, activity_id),
    FOREIGN KEY (student_id) REFERENCES STUDENTS(student_id),
    FOREIGN KEY (activity_id) REFERENCES EXTRACURRICULAR_ACTIVITIES(activity_id)
);

CREATE TABLE FINANCIAL_FEES (
    fee_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    fee_type VARCHAR(50),
    amount DECIMAL(10,2),
    due_date DATE,
    status VARCHAR(50),
    FOREIGN KEY (student_id) REFERENCES STUDENTS(student_id)
);

CREATE TABLE PAYMENTS (
    payment_id INT PRIMARY KEY AUTO_INCREMENT,
    fee_id INT,
    amount DECIMAL(10,2),
    payment_method VARCHAR(50),
    payment_date DATE,
    FOREIGN KEY (fee_id) REFERENCES FINANCIAL_FEES(fee_id)
);

CREATE TABLE NOTIFICATIONS (
    notification_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,
    message TEXT,
    is_read BOOLEAN,
    created_at DATETIME,
    FOREIGN KEY (user_id) REFERENCES USERS(user_id)
);

-- BACKUP TABLE (No FK needed)
CREATE TABLE BACKUP_RECORDS (
    backup_id INT PRIMARY KEY AUTO_INCREMENT,
    date_time DATETIME,
    location VARCHAR(255),
    success_flag BOOLEAN
);