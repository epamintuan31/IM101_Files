CREATE DATABASE IF NOT EXISTS ermodel_db;
USE ermodel_db;

CREATE TABLE student (
  username varchar(50) NOT NULL,
  PRIMARY KEY (username)
) ENGINE=InnoDB;

CREATE TABLE assignment (
  shortname varchar(50) NOT NULL,
  due_date date NOT NULL,
  url varchar(255) DEFAULT NULL,
  PRIMARY KEY (shortname)
) ENGINE=InnoDB;

CREATE TABLE submission (
  username varchar(50) NOT NULL,
  shortname varchar(50) NOT NULL,
  version int NOT NULL,
  submit_date date NOT NULL,
  data text,
  PRIMARY KEY (username, shortname, version),

  CONSTRAINT fk_submission_student FOREIGN KEY (username) 
      REFERENCES student (username) 
      ON DELETE CASCADE 
      ON UPDATE CASCADE,
  
  CONSTRAINT fk_submission_assignment FOREIGN KEY (shortname) 
      REFERENCES assignment (shortname) 
      ON DELETE CASCADE 
      ON UPDATE CASCADE 
) ENGINE=InnoDB;

DESCRIBE student;
DESCRIBE assignment;
DESCRIBE submission;