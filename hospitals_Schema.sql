CREATE DATABASE     hospital;
USE                 hospital;

CREATE TABLE hospitals( -- Extra
hospital_id       INT PRIMARY KEY,
treats            VARCHAR (100) NOT NULL,
hospital_name     VARCHAR (50) NOT NULL,
hospital_location VARCHAR (100) NOT NULL
);


CREATE TABLE departments(
department_id     INT PRIMARY KEY NOT NULL,
hospital_id       INT NOT NULL, -- Extra
dept_name         VARCHAR (100) NOT NULL,
dept_location     VARCHAR(100),
floor_number      INT NOT NULL,
dept_timing       VARCHAR (100), -- Extra
FOREIGN KEY (hospital_id) REFERENCES hospitals(hospital_id) -- Extra
);

CREATE TABLE doctors(
doctor_id            INT PRIMARY KEY,
hospital_id          INT, -- Extra
department_id        INT,
					 FOREIGN KEY (department_id) 
                     REFERENCES departments(department_id),
doctor_name          VARCHAR (100) NOT NULL,
doctor_specilization VARCHAR (100) NOT NULL,
salary               DECIMAL (10,2) CHECK (salary > 0),
joining_date         DATE
);

CREATE TABLE patients(
patient_id        INT PRIMARY KEY,
patient_name      VARCHAR(100) NOT NULL,
gender            VARCHAR(20) CHECK (gender 
                  IN ("male","female","other")),
dob               DATE NOT NULL, 
city              VARCHAR (100), -- Extra
phone             INT UNIQUE                
);

CREATE TABLE appointment(
appointment_id     INT PRIMARY KEY,
appointment_date   DATETIME,
doctor_id          INT,
patient_id         INT,
status_            VARCHAR(50) CHECK (status_ 
				   IN("Scheduled", "Completed", "Cancelled")),
FOREIGN KEY (doctor_id) REFERENCES doctors(doctor_id), 
FOREIGN KEY (patient_id) REFERENCES patient(patient_id)                
);
