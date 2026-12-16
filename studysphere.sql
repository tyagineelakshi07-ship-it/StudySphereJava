CREATE DATABASE IF NOT EXISTS StudySphereDB;

USE StudySphereDB;

CREATE TABLE Users (
    user_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


CREATE TABLE PomodoroSessions (
    session_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    session_type ENUM('Focus', 'Short Break', 'Long Break') NOT NULL,
    start_time DATETIME NOT NULL,
    end_time DATETIME,
    planned_duration INT NOT NULL,
    actual_duration INT DEFAULT 0,
    status ENUM('Completed', 'Interrupted', 'Running')
        DEFAULT 'Running',

    FOREIGN KEY (user_id)
        REFERENCES Users(user_id)
        ON DELETE CASCADE
);


CREATE TABLE Tasks (
    task_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    due_date DATE,
    priority ENUM('Low', 'Medium', 'High')
        DEFAULT 'Medium',
    status ENUM('Pending', 'In Progress', 'Completed')
        DEFAULT 'Pending',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (user_id)
        REFERENCES Users(user_id)
        ON DELETE CASCADE
);


CREATE TABLE Quizzes (
    quiz_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    title VARCHAR(200) NOT NULL,
    topic VARCHAR(150),
    difficulty ENUM('Easy', 'Medium', 'Hard')
        DEFAULT 'Medium',
    total_questions INT DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (user_id)
        REFERENCES Users(user_id)
        ON DELETE CASCADE
);


CREATE TABLE QuizQuestions (
    question_id INT PRIMARY KEY AUTO_INCREMENT,
    quiz_id INT NOT NULL,
    question_text TEXT NOT NULL,
    options JSON NOT NULL,
    correct_answer VARCHAR(255) NOT NULL,
    explanation TEXT,

    FOREIGN KEY (quiz_id)
        REFERENCES Quizzes(quiz_id)
        ON DELETE CASCADE
);


CREATE TABLE QuizAttempts (
    attempt_id INT PRIMARY KEY AUTO_INCREMENT,
    quiz_id INT NOT NULL,
    user_id INT NOT NULL,
    score DECIMAL(6,2) DEFAULT 0,
    total_marks DECIMAL(6,2) NOT NULL,
    attempted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (quiz_id)
        REFERENCES Quizzes(quiz_id),
    FOREIGN KEY (user_id)
        REFERENCES Users(user_id)
        ON DELETE CASCADE
);


CREATE TABLE QuizAttemptAnswers (
    answer_id INT PRIMARY KEY AUTO_INCREMENT,
    attempt_id INT NOT NULL,
    question_id INT NOT NULL,
    selected_answer VARCHAR(255),
    is_correct BOOLEAN DEFAULT FALSE,

    FOREIGN KEY (attempt_id)
        REFERENCES QuizAttempts(attempt_id)
        ON DELETE CASCADE,

    FOREIGN KEY (question_id)
        REFERENCES QuizQuestions(question_id)
);


CREATE TABLE Performance (
    performance_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    subject VARCHAR(100) NOT NULL,
    activity_name VARCHAR(150),
    score DECIMAL(7,2),
    max_score DECIMAL(7,2),
    activity_date DATE NOT NULL,
    remarks TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (user_id)
        REFERENCES Users(user_id)
        ON DELETE CASCADE
);


CREATE TABLE Notes (
    note_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    title VARCHAR(200) NOT NULL,
    content LONGTEXT,
    is_favorite BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,

    FOREIGN KEY (user_id)
        REFERENCES Users(user_id)
        ON DELETE CASCADE
);


CREATE TABLE UserSettings (
    setting_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL UNIQUE,
    theme ENUM('Light', 'Dark', 'System')
        DEFAULT 'Light',
    notifications_enabled BOOLEAN DEFAULT TRUE,
    daily_study_goal INT DEFAULT 120,
    language VARCHAR(30) DEFAULT 'English',

    FOREIGN KEY (user_id)
        REFERENCES Users(user_id)
        ON DELETE CASCADE
);


CREATE TABLE YouTubeManager (
    video_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOTNULL,
    video_title VARCHAR(255) NOT NULL,
    video_url VARCHAR(500) NOT NULL,
    channel_name VARCHAR(150),
    category VARCHAR(100),
    description TEXT,
    is_favorite BOOLEAN DEFAULT FALSE,
    added_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (user_id)
        REFERENCES Users(user_id)
        ON DELETE CASCADE
);



SHOW TABLES;

USE StudySphereDB;

INSERT INTO Users (full_name, email, password_hash)
VALUES
('Charvi', 'charvi@example.com', 'sample_hash_1'),
('Neelakshi', 'neelakshi@example.com', 'sample_hash_2'),
('Aayushi', 'aayushi@example.com', 'sample_hash_3');

INSERT INTO PomodoroSessions
(user_id, session_type, start_time, end_time,
 planned_duration, actual_duration, status)
VALUES
(1, 'Focus', '2026-11-25 09:00:00', '2026-11-25 09:25:00', 25, 25, 'Completed'),
(2, 'Short Break', '2026-11-25 10:00:00', '2026-11-25 10:05:00', 5, 5, 'Completed'),
(3, 'Focus', '2026-11-25 11:00:00', NULL, 25, 0, 'Running');

INSERT INTO Tasks
(user_id, title, description, due_date, priority, status)
VALUES
(1, 'Study SQL', 'Practice joins and subqueries', '2026-11-27', 'High', 'Pending'),
(2, 'Complete Java', 'Practice OOP concepts', '2026-11-28', 'Medium', 'In Progress'),
(3, 'Prepare Quiz', 'Prepare DBMS questions', '2026-11-29', 'High', 'Completed');

INSERT INTO Quizzes
(user_id, title, topic, difficulty, total_questions)
VALUES
(1, 'SQL Basics', 'DBMS', 'Easy', 2),
(2, 'Java OOP', 'Java', 'Medium', 2),
(3, 'Python Basics', 'Python', 'Easy', 2);

INSERT INTO QuizQuestions
(quiz_id, question_text, options, correct_answer, explanation)
VALUES
(1, 'Which command retrieves data?',
 '["SELECT", "INSERT", "DELETE", "UPDATE"]',
 'SELECT', 'SELECT retrieves records from a table.'),

(1, 'Which key uniquely identifies a row?',
 '["Foreign Key", "Primary Key", "Alternate Key", "None"]',
 'Primary Key', 'Primary Key uniquely identifies each row.'),

(2, 'Which keyword creates a class in Java?',
 '["define", "class", "create", "object"]',
 'class', 'The class keyword declares a Java class.'),

(2, 'Which concept supports multiple forms?',
 '["Inheritance", "Polymorphism", "Encapsulation", "Abstraction"]',
 'Polymorphism', 'Polymorphism means many forms.'),

(3, 'Which library is used for arrays in Python?',
 '["NumPy", "Flask", "Django", "Tkinter"]',
 'NumPy', 'NumPy provides array functionality.');
 
 INSERT INTO QuizAttempts
(quiz_id, user_id, score, total_marks)
VALUES
(1, 1, 8, 10),
(2, 2, 9, 10),
(3, 3, 7, 10);

INSERT INTO QuizAttemptAnswers
(attempt_id, question_id, selected_answer, is_correct)
VALUES
(1, 1, 'SELECT', TRUE),
(1, 2, 'Primary Key', TRUE),
(2, 3, 'class', TRUE),
(2, 4, 'Polymorphism', TRUE),
(3, 5, 'NumPy', TRUE);

INSERT INTO Performance
(user_id, subject, activity_name, score, max_score, activity_date, remarks)
VALUES
(1, 'DBMS', 'SQL Assignment', 18, 20, '2026-11-24', 'Good performance'),
(2, 'Java', 'OOP Test', 85, 100, '2026-11-24', 'Good understanding'),
(3, 'Python', 'Pandas Test', 90, 100, '2026-11-25', 'Excellent work');

INSERT INTO Notes
(user_id, title, content, is_favorite)
VALUES
(1, 'DBMS Notes', 'Primary keys, foreign keys and normalization.', TRUE),
(2, 'Java Notes', 'Inheritance, polymorphism and abstraction.', FALSE),
(3, 'Python Notes', 'NumPy, Pandas and DataFrames.', TRUE);

INSERT INTO UserSettings
(user_id, theme, notifications_enabled, daily_study_goal, language)
VALUES
(1, 'Dark', TRUE, 120, 'English'),
(2, 'Light', TRUE, 90, 'English'),
(3, 'System', FALSE, 150, 'English');

INSERT INTO YouTubeManager
(user_id, video_title, video_url, channel_name, category, description, is_favorite)
VALUES
(1, 'SQL Tutorial',
 'https://www.youtube.com/watch?v=HXV3zeQKqGY',
 'freeCodeCamp', 'DBMS', 'SQL learning video', TRUE),

(2, 'Java Tutorial',
 'https://www.youtube.com/watch?v=eIrMbAQSU34',
 'Programming with Mosh', 'Java', 'Java basics', TRUE),

(3, 'Python Tutorial',
 'https://www.youtube.com/watch?v=rfscVS0vtbw',
 'freeCodeCamp', 'Python', 'Python beginner tutorial', FALSE);