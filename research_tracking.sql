-- Drop existing types and objects
DROP TYPE IF EXISTS project_status CASCADE;
DROP TYPE IF EXISTS publication_type CASCADE;

DROP TABLE IF EXISTS Funding CASCADE;
DROP TABLE IF EXISTS Publication CASCADE;
DROP TABLE IF EXISTS Project CASCADE;
DROP TABLE IF EXISTS Institution CASCADE;
DROP TABLE IF EXISTS Supervisor CASCADE;
DROP TABLE IF EXISTS Student CASCADE;
DROP TABLE IF EXISTS Person CASCADE;

DROP FUNCTION IF EXISTS check_project_dates() CASCADE;
DROP TRIGGER IF EXISTS trg_check_project_dates ON Project CASCADE;

DROP PROCEDURE IF EXISTS add_project;
DROP FUNCTION IF EXISTS get_projects_by_status(project_status);

-- Create ENUM Types
CREATE TYPE project_status AS ENUM ('Ongoing', 'Completed', 'On Hold');
CREATE TYPE publication_type AS ENUM ('Journal', 'Conference');

-- Create Base Table
CREATE TABLE Person (
    person_id SERIAL PRIMARY KEY,
    name VARCHAR(30) NOT NULL,
    email VARCHAR(30) NOT NULL,
    phone VARCHAR(20) NOT NULL
);

-- Create Inherited Tables
CREATE TABLE Student (
    student_id INT,
    degree_program VARCHAR(50) NOT NULL,
    enrollment_date DATE NOT NULL,
    UNIQUE (person_id)
) INHERITS (Person);

CREATE TABLE Supervisor (
    staff_id INT,
    department VARCHAR(30) NOT NULL,
    position VARCHAR(20) NOT NULL,
    UNIQUE (person_id)
) INHERITS (Person);

-- Institution Table
CREATE TABLE Institution (
    institution_id SERIAL PRIMARY KEY,
    name VARCHAR(30) NOT NULL,
    location VARCHAR(60) NOT NULL,
    insti_email VARCHAR(30) NOT NULL
);

-- Project Table
CREATE TABLE Project (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(60) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    status project_status NOT NULL,
    supervisor_id INT REFERENCES Supervisor(person_id),
    institution_id INT REFERENCES Institution(institution_id),
    student_ids INT[]
);

-- Publication Table
CREATE TABLE Publication (
    publication_id SERIAL PRIMARY KEY,
    title VARCHAR(60) NOT NULL,
    publication_date DATE NOT NULL,
    project_id INT REFERENCES Project(project_id),
    type publication_type NOT NULL
);

-- Funding Table
CREATE TABLE Funding (
    funding_id SERIAL PRIMARY KEY,
    amount NUMERIC(12,2) NOT NULL,
    project_id INT REFERENCES Project(project_id)
);

-- Trigger Function
CREATE OR REPLACE FUNCTION check_project_dates() RETURNS TRIGGER AS $$
BEGIN
    IF NEW.end_date <= NEW.start_date THEN
        RAISE EXCEPTION 'End date must be after start date';
    END IF;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Trigger
CREATE TRIGGER trg_check_project_dates
BEFORE INSERT OR UPDATE ON Project
FOR EACH ROW EXECUTE FUNCTION check_project_dates();

-- Stored Procedure
CREATE OR REPLACE PROCEDURE add_project(
    p_title VARCHAR,
    p_start DATE,
    p_end DATE,
    p_status project_status,
    p_supervisor INT,
    p_institution INT,
    p_students INT[]
)
LANGUAGE plpgsql
AS $$
BEGIN
    INSERT INTO Project(title, start_date, end_date, status, supervisor_id, institution_id, student_ids)
    VALUES (p_title, p_start, p_end, p_status, p_supervisor, p_institution, p_students);
END;
$$;

-- Stored Function
CREATE OR REPLACE FUNCTION get_projects_by_status(p_status project_status)
RETURNS TABLE (project_id INT, title VARCHAR) AS $$
BEGIN
    RETURN QUERY SELECT project_id, title FROM Project WHERE status = p_status;
END;
$$ LANGUAGE plpgsql;

-- Insert Data
-- Institution
INSERT INTO Institution (name, location, insti_email) VALUES 
('Sunderland University', 'UK', 'admin@sunderland.ac.uk'),
('Durham University', 'UK', 'info@durham.ac.uk'),
('Newcastle University', 'UK', 'hello@newcastle.ac.uk'),
('Oxford University', 'UK', 'contact@ox.ac.uk'),
('Cambridge University', 'UK', 'connect@cam.ac.uk'),
('Manchester University', 'UK', 'query@manchester.ac.uk'),
('Leeds University', 'UK', 'info@leeds.ac.uk'),
('Sheffield University', 'UK', 'team@sheffield.ac.uk'),
('Birmingham University', 'UK', 'admin@bham.ac.uk'),
('Liverpool University', 'UK', 'ask@liverpool.ac.uk');

-- Supervisor
INSERT INTO Supervisor (staff_id, name, email, phone, department, position) VALUES
(1001, 'Dr. Smith', 'smith@sunderland.ac.uk', '0191-123456', 'CS', 'Lecturer'),
(1002, 'Dr. Adams', 'adams@durham.ac.uk', '0191-654321', 'AI', 'Senior Lecturer'),
(1003, 'Dr. Lee', 'lee@newcastle.ac.uk', '0191-111111', 'Math', 'Lecturer'),
(1004, 'Dr. Green', 'green@ox.ac.uk', '01865-123123', 'Physics', 'Reader'),
(1005, 'Dr. White', 'white@cam.ac.uk', '01223-456456', 'Biology', 'Professor'),
(1006, 'Dr. Black', 'black@manchester.ac.uk', '0161-222222', 'CS', 'Lecturer'),
(1007, 'Dr. Rose', 'rose@leeds.ac.uk', '0113-333333', 'AI', 'Lecturer'),
(1008, 'Dr. Brown', 'brown@sheffield.ac.uk', '0114-444444', 'Chemistry', 'Reader'),
(1009, 'Dr. Grey', 'grey@bham.ac.uk', '0121-555555', 'Law', 'Professor'),
(1010, 'Dr. Violet', 'violet@liverpool.ac.uk', '0151-666666', 'CS', 'Lecturer');

-- Student
INSERT INTO Student (student_id, name, email, phone, degree_program, enrollment_date) VALUES
(2001, 'Alice', 'alice@student.com', '07001', 'MSc CS', '2023-09-01'),
(2002, 'Bob', 'bob@student.com', '07002', 'MSc AI', '2023-09-01'),
(2003, 'Charlie', 'charlie@student.com', '07003', 'MSc DS', '2023-09-01'),
(2004, 'David', 'david@student.com', '07004', 'MSc Cyber', '2023-09-01'),
(2005, 'Eva', 'eva@student.com', '07005', 'MSc Robotics', '2023-09-01'),
(2006, 'Frank', 'frank@student.com', '07006', 'MSc CS', '2023-09-01'),
(2007, 'Grace', 'grace@student.com', '07007', 'MSc AI', '2023-09-01'),
(2008, 'Hannah', 'hannah@student.com', '07008', 'MSc DS', '2023-09-01'),
(2009, 'Ian', 'ian@student.com', '07009', 'MSc Cyber', '2023-09-01'),
(2010, 'Jack', 'jack@student.com', '07010', 'MSc Robotics', '2023-09-01');

-- Projects via stored procedure
CALL add_project('AI Research', '2024-01-01', '2024-12-31', 'Ongoing', 1, 1, ARRAY[2001, 2002]);
CALL add_project('Cybersecurity Analysis', '2023-05-01', '2024-05-01', 'Ongoing', 2, 2, ARRAY[2003]);
CALL add_project('Quantum Computing Study', '2023-06-15', '2024-06-14', 'Completed', 3, 3, ARRAY[2004]);
CALL add_project('Machine Learning Models', '2024-02-01', '2025-01-31', 'Ongoing', 4, 4, ARRAY[2005, 2006]);
CALL add_project('Biotech Research', '2023-07-01', '2024-07-01', 'On Hold', 5, 5, ARRAY[2007]);
CALL add_project('AI in Education', '2024-01-10', '2024-11-30', 'Ongoing', 6, 6, ARRAY[2008]);
CALL add_project('Sustainable Energy', '2023-04-01', '2024-04-01', 'Completed', 7, 7, ARRAY[2009, 2010]);
CALL add_project('Nanotech Innovation', '2023-08-01', '2024-08-01', 'Ongoing', 8, 8, ARRAY[2001]);
CALL add_project('Legal AI Systems', '2023-09-01', '2024-09-01', 'On Hold', 9, 9, ARRAY[2002, 2003]);
CALL add_project('Data Privacy Study', '2023-10-01', '2024-10-01', 'Ongoing', 10, 10, ARRAY[2004]);

-- Publications
INSERT INTO Publication (title, publication_date, project_id, type) VALUES
('AI Model Accuracy', '2024-03-15', 1, 'Journal'),
('Quantum Algorithms', '2024-06-20', 3, 'Conference'),
('Education with AI', '2024-05-10', 6, 'Journal'),
('Cyber Threat Landscape', '2023-12-01', 2, 'Conference'),
('Nanotech Applications', '2024-02-18', 8, 'Journal'),
('Sustainable Grids', '2024-04-10', 7, 'Conference'),
('Biotech Breakthroughs', '2023-12-25', 5, 'Journal'),
('Legal Frameworks for AI', '2024-08-30', 9, 'Journal'),
('Machine Learning Use Cases', '2024-09-15', 4, 'Conference'),
('Data Ethics Review', '2024-11-01', 10, 'Conference');

-- Funding
INSERT INTO Funding (amount, project_id) VALUES
(25000.00, 1),
(18000.50, 2),
(30000.00, 3),
(22000.00, 4),
(27000.00, 5),
(21000.00, 6),
(19000.00, 7),
(35000.00, 8),
(26000.00, 9),
(24000.00, 10);
