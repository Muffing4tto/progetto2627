CREATE DATABASE progetto;
USE progetto;

CREATE TABLE IF NOT EXISTS `USER_TYPE` (
	`user_type_id` INT NOT NULL AUTO_INCREMENT UNIQUE,
	`name` VARCHAR(20) NOT NULL,
	PRIMARY KEY(`user_type_id`)
);


CREATE TABLE IF NOT EXISTS `USER_ACCOUNT` (
	`user_id` BIGINT NOT NULL AUTO_INCREMENT UNIQUE,
	`hashed_psw` VARCHAR(255) NOT NULL,
	`tax_code` VARCHAR(16) UNIQUE DEFAULT NULL,
	`email` VARCHAR(50) DEFAULT NULL,
	`user_type_id` INT NOT NULL DEFAULT 1,
	`institute_id` INT DEFAULT NULL,
	`username` VARCHAR(30) NOT NULL UNIQUE,
	PRIMARY KEY(`user_id`),
	CONSTRAINT `USER_ACCOUNT_unique_0` UNIQUE (`tax_code`),
	CONSTRAINT `USER_ACCOUNT_unique_1` UNIQUE (`email`)
);


CREATE TABLE IF NOT EXISTS `SUBJECT` (
	`subject_id` INT NOT NULL AUTO_INCREMENT,
	`display` VARCHAR(40) NOT NULL,
	PRIMARY KEY(`subject_id`)
);


CREATE TABLE IF NOT EXISTS `GRADE_TYPE` (
	`grade_type_id` INT NOT NULL AUTO_INCREMENT UNIQUE,
	`type` VARCHAR(15) NOT NULL,
	PRIMARY KEY(`grade_type_id`)
);


CREATE TABLE IF NOT EXISTS `GRADE` (
	`grade_id` INT NOT NULL AUTO_INCREMENT,
	`student_id` BIGINT NOT NULL,
	`teaching_id` INT NOT NULL,
	`display` VARCHAR(4) NOT NULL,
	`value` NUMERIC(4,2) CHECK(`value` >= 0 AND `value` <= 10),
	`date` DATE NOT NULL,
	`grade_type_id` INT NOT NULL,
	PRIMARY KEY(`grade_id`, `student_id`, `teaching_id`)
);


CREATE TABLE IF NOT EXISTS `EVENT_TYPE` (
	`event_type_id` INT NOT NULL AUTO_INCREMENT UNIQUE,
	`value` VARCHAR(30) NOT NULL,
	PRIMARY KEY(`event_type_id`)
);


CREATE TABLE IF NOT EXISTS `EVENT` (
	`event_id` INT NOT NULL AUTO_INCREMENT UNIQUE,
	`date` DATETIME NOT NULL,
	`note` VARCHAR(120) NOT NULL,
	`student_id` BIGINT NOT NULL,
	`event_type_id` INT NOT NULL,
	PRIMARY KEY(`event_id`)
);


CREATE TABLE IF NOT EXISTS `CLASS` (
	`class_id` INT NOT NULL AUTO_INCREMENT UNIQUE,
	`school_year` VARCHAR(9) NOT NULL,
	`name` VARCHAR(10) NOT NULL,
	PRIMARY KEY(`class_id`)
);


CREATE TABLE IF NOT EXISTS `CLASS_ENROLLMENT` (
	`class_id` INT NOT NULL,
	`student_id` BIGINT NOT NULL,
	PRIMARY KEY(`class_id`, `student_id`)
);


CREATE TABLE IF NOT EXISTS `TEACHING` (
	`teacher_id` BIGINT NOT NULL,
	`subject_id` INT NOT NULL,
	`class_id` INT NOT NULL,
	`teaching_id` INT NOT NULL AUTO_INCREMENT,
	PRIMARY KEY(`teaching_id`),
	CONSTRAINT `TEACHING_unique_0` UNIQUE (`subject_id`, `class_id`, `teacher_id`)
);


CREATE TABLE IF NOT EXISTS `LESSON` (
	`lesson_id` INT NOT NULL AUTO_INCREMENT UNIQUE,
	`start_at` DATETIME NOT NULL,
	`end_at` DATETIME NOT NULL,
	`description` VARCHAR(150) NOT NULL,
	`lesson_state_id` INT NOT NULL,
	`teaching_id` INT NOT NULL,
	PRIMARY KEY(`lesson_id`)
);


CREATE TABLE IF NOT EXISTS `HOMEWORK` (
	`homework_id` INT NOT NULL AUTO_INCREMENT UNIQUE,
	`description` VARCHAR(150) NOT NULL,
	`deadline` DATETIME NOT NULL,
	`teaching_id` INT NOT NULL,
	PRIMARY KEY(`homework_id`)
);


CREATE TABLE IF NOT EXISTS `ATTENDANCE` (
	`lesson_id` INT NOT NULL,
	`student_id` BIGINT NOT NULL,
	`status_id` INT NOT NULL,
	`justified` BOOLEAN NOT NULL DEFAULT false,
	`justified_date` DATE,
	PRIMARY KEY(`lesson_id`, `student_id`)
);


CREATE TABLE IF NOT EXISTS `ATTENDANCE_STATUS` (
	`id` INT NOT NULL AUTO_INCREMENT UNIQUE,
	`value` VARCHAR(25) NOT NULL,
	PRIMARY KEY(`id`)
);


CREATE TABLE IF NOT EXISTS `INSTITUTE` (
	`institute_id` INT NOT NULL AUTO_INCREMENT UNIQUE,
	`name` VARCHAR(50) NOT NULL,
	PRIMARY KEY(`institute_id`)
);


CREATE TABLE IF NOT EXISTS `COMMUNICATION` (
	`communication_id` INT NOT NULL AUTO_INCREMENT UNIQUE,
	`date` DATE NOT NULL,
	`title` VARCHAR(120) NOT NULL,
	`description` VARCHAR(150) NOT NULL,
	`institute_id` INT,
	PRIMARY KEY(`communication_id`)
);


CREATE TABLE IF NOT EXISTS `COMMUNICATION_RECIPIENT` (
	`communication_id` INT NOT NULL,
	`student_id` BIGINT NOT NULL,
	`already_read` BOOLEAN NOT NULL DEFAULT false,
	PRIMARY KEY(`communication_id`, `student_id`)
);


ALTER TABLE `USER_ACCOUNT`
ADD FOREIGN KEY(`user_type_id`) REFERENCES `USER_TYPE`(`user_type_id`)
ON UPDATE NO ACTION ON DELETE NO ACTION;
ALTER TABLE `GRADE`
ADD FOREIGN KEY(`student_id`) REFERENCES `USER_ACCOUNT`(`user_id`)
ON UPDATE CASCADE ON DELETE CASCADE;
ALTER TABLE `GRADE`
ADD FOREIGN KEY(`grade_type_id`) REFERENCES `GRADE_TYPE`(`grade_type_id`)
ON UPDATE NO ACTION ON DELETE NO ACTION;
ALTER TABLE `EVENT`
ADD FOREIGN KEY(`student_id`) REFERENCES `USER_ACCOUNT`(`user_id`)
ON UPDATE CASCADE ON DELETE CASCADE;
ALTER TABLE `EVENT`
ADD FOREIGN KEY(`event_type_id`) REFERENCES `EVENT_TYPE`(`event_type_id`)
ON UPDATE NO ACTION ON DELETE NO ACTION;
ALTER TABLE `CLASS_ENROLLMENT`
ADD FOREIGN KEY(`class_id`) REFERENCES `CLASS`(`class_id`)
ON UPDATE NO ACTION ON DELETE CASCADE;
ALTER TABLE `CLASS_ENROLLMENT`
ADD FOREIGN KEY(`student_id`) REFERENCES `USER_ACCOUNT`(`user_id`)
ON UPDATE CASCADE ON DELETE CASCADE;
ALTER TABLE `TEACHING`
ADD FOREIGN KEY(`teacher_id`) REFERENCES `USER_ACCOUNT`(`user_id`)
ON UPDATE CASCADE ON DELETE CASCADE;
ALTER TABLE `TEACHING`
ADD FOREIGN KEY(`subject_id`) REFERENCES `SUBJECT`(`subject_id`)
ON UPDATE CASCADE ON DELETE NO ACTION;
ALTER TABLE `TEACHING`
ADD FOREIGN KEY(`class_id`) REFERENCES `CLASS`(`class_id`)
ON UPDATE CASCADE ON DELETE CASCADE;
ALTER TABLE `HOMEWORK`
ADD FOREIGN KEY(`teaching_id`) REFERENCES `TEACHING`(`teaching_id`)
ON UPDATE CASCADE ON DELETE CASCADE;
ALTER TABLE `LESSON`
ADD FOREIGN KEY(`teaching_id`) REFERENCES `TEACHING`(`teaching_id`)
ON UPDATE NO ACTION ON DELETE CASCADE;
ALTER TABLE `ATTENDANCE`
ADD FOREIGN KEY(`status_id`) REFERENCES `ATTENDANCE_STATUS`(`id`)
ON UPDATE NO ACTION ON DELETE NO ACTION;
ALTER TABLE `ATTENDANCE`
ADD FOREIGN KEY(`lesson_id`) REFERENCES `LESSON`(`lesson_id`)
ON UPDATE NO ACTION ON DELETE CASCADE;
ALTER TABLE `ATTENDANCE`
ADD FOREIGN KEY(`student_id`) REFERENCES `USER_ACCOUNT`(`user_id`)
ON UPDATE CASCADE ON DELETE CASCADE;
ALTER TABLE `USER_ACCOUNT`
ADD FOREIGN KEY(`institute_id`) REFERENCES `INSTITUTE`(`institute_id`)
ON UPDATE NO ACTION ON DELETE NO ACTION;
ALTER TABLE `COMMUNICATION`
ADD FOREIGN KEY(`institute_id`) REFERENCES `INSTITUTE`(`institute_id`)
ON UPDATE NO ACTION ON DELETE NO ACTION;
ALTER TABLE `COMMUNICATION_RECIPIENT`
ADD FOREIGN KEY(`communication_id`) REFERENCES `COMMUNICATION`(`communication_id`)
ON UPDATE NO ACTION ON DELETE NO ACTION;
ALTER TABLE `COMMUNICATION_RECIPIENT`
ADD FOREIGN KEY(`student_id`) REFERENCES `USER_ACCOUNT`(`user_id`)
ON UPDATE NO ACTION ON DELETE NO ACTION;
ALTER TABLE `GRADE`
ADD FOREIGN KEY(`teaching_id`) REFERENCES `TEACHING`(`teaching_id`)
ON UPDATE CASCADE ON DELETE CASCADE;


/* ADDING DATA */

/* USER TYPES */
INSERT INTO USER_TYPE (name)
VALUES
("admin"),
("principal"),
("teacher"),
("student");

/* INSTITUTES */
INSERT INTO INSTITUTE (name)
VALUES ("Levi-Ponti");

/* CLASSES */
INSERT INTO CLASS (school_year, name)
VALUES ("2026-2027", "5BIN");

/* ATTENDANCE STATUS */
INSERT INTO ATTENDANCE_STATUS (value)
VALUES
("Presente"),
("Presente fuori scuola"),
("Assente"),
("Ritardo"),
("Uscita anticipata");

/* EVENT TYPES */
INSERT INTO EVENT_TYPE (value)
VALUES
("Ritardo breve"),
("Ritardo"),
("Uscita anticipata");

/* USERS */
INSERT INTO USER_ACCOUNT (username, hashed_psw, user_type_id, institute_id)
VALUES
("admin",  "$2a$12$5WNWHa50BTL2mErqqpBPkOmE6e/kQlWTT/YC/Grnpk4Ib3ln51SxO", 1, NULL), /* PASSWORD @Admin123! */
("martin", "$2a$12$eUzC1YW8ZiS80PFN/XJXFOmHj2IZoC/PdeRVrskZxq.OK1fMcwwxW", 3, 1), /* PASSWORD docente */
("mikhail", "$2a$12$1fKcckuCJWK5aZMay14suemarxBgnkG57WTakWqg/lp3BASCejKji", 4, 1); /* PASSWORD studente */


/* MADE WITH AI */
INSERT INTO USER_ACCOUNT (username, hashed_psw, tax_code, email, user_type_id, institute_id)
VALUES
("giulia", "$2a$12$eUzC1YW8ZiS80PFN/XJXFOmHj2IZoC/PdeRVrskZxq.OK1fMcwwxW", "BNCGLI80A41F205X", "giulia.bianchi@example.it", 3, 1),
("luca",   "$2a$12$1fKcckuCJWK5aZMay14suemarxBgnkG57WTakWqg/lp3BASCejKji", "RSSLCU08B12H501Y", "luca.rossi@example.it", 4, 1),
("sara",   "$2a$12$1fKcckuCJWK5aZMay14suemarxBgnkG57WTakWqg/lp3BASCejKji", "VRDSRA08C52F205Z", "sara.verdi@example.it", 4, 1),
("andrea", "$2a$12$1fKcckuCJWK5aZMay14suemarxBgnkG57WTakWqg/lp3BASCejKji", "NRIDRA07D10L219W", "andrea.neri@example.it", 4, 1);


/* SUBJECTS */
INSERT INTO SUBJECT (display)
VALUES
("Matematica"),
("Italiano"),
("Inglese"),
("Informatica");

/* GRADE TYPES */
INSERT INTO GRADE_TYPE (type)
VALUES
("Orale"),
("Scritto"),
("Pratico");

/* CLASS ENROLLMENTS (classe 1 = 5BIN) */
INSERT INTO CLASS_ENROLLMENT (class_id, student_id)
VALUES
(1, 3),
(1, 5),
(1, 6),
(1, 7);

/* TEACHINGS
   1 = martin - Matematica
   2 = martin - Informatica
   3 = giulia - Italiano
   4 = giulia - Inglese */
INSERT INTO TEACHING (teacher_id, subject_id, class_id)
VALUES
(2, 1, 1),
(2, 4, 1),
(4, 2, 1),
(4, 3, 1);

/* MADE WITH AI */
/* LESSONS
   lesson_state_id: 1 = programmata, 2 = svolta */
INSERT INTO LESSON (start_at, end_at, description, lesson_state_id, teaching_id)
VALUES
("2026-09-14 08:00:00", "2026-09-14 09:00:00", "Introduzione alle equazioni di primo grado", 2, 1),
("2026-09-15 10:00:00", "2026-09-15 11:00:00", "Fondamenti di algoritmi e pseudocodice", 2, 2),
("2026-09-16 09:00:00", "2026-09-16 10:00:00", "Il Romanticismo italiano: caratteri generali", 2, 3),
("2026-09-17 11:00:00", "2026-09-17 12:00:00", "Present simple e present continuous", 2, 4),
("2027-01-12 08:00:00", "2027-01-12 09:00:00", "Sistemi di equazioni lineari", 1, 1),
("2027-01-13 10:00:00", "2027-01-13 11:00:00", "Query SQL con JOIN", 1, 2);


/* HOMEWORK */
INSERT INTO HOMEWORK (description, deadline, teaching_id)
VALUES
("Esercizi 1-20 pag. 54 sulle equazioni di primo grado", "2026-09-21 23:59:00", 1),
("Scrivere lo pseudocodice per la ricerca binaria", "2026-09-22 23:59:00", 2),
("Parafrasi del componimento assegnato in classe", "2026-09-23 23:59:00", 3),
("Esercizi di grammatica unità 4 del libro di testo", "2026-09-24 23:59:00", 4);

/* ATTENDANCE (lezioni 1 e 2, tutti gli studenti della classe) */
INSERT INTO ATTENDANCE (lesson_id, student_id, status_id, justified, justified_date)
VALUES
(1, 3, 1, false, NULL),
(1, 5, 1, false, NULL),
(1, 6, 4, true,  "2026-09-15"),
(1, 7, 3, true,  "2026-09-15"),
(2, 3, 1, false, NULL),
(2, 5, 5, false, NULL),
(2, 6, 1, false, NULL),
(2, 7, 1, false, NULL);

/* GRADES
   grade_type_id: 1 = Orale, 2 = Scritto, 3 = Pratico */
INSERT INTO GRADE (student_id, teaching_id, display, value, date, grade_type_id)
VALUES
(3, 1, "7",   7.00, "2026-10-08", 2),
(5, 1, "5+",  5.50, "2026-10-08", 2),
(6, 1, "8",   8.00, "2026-10-08", 2),
(7, 1, "4",   4.00, "2026-10-08", 2),
(3, 2, "9",   9.00, "2026-10-12", 3),
(5, 2, "6.5", 6.50, "2026-10-12", 3),
(6, 2, "7+",  7.50, "2026-10-12", 3),
(7, 2, "6",   6.00, "2026-10-12", 3),
(3, 3, "7-",  6.75, "2026-11-03", 1),
(5, 3, "6",   6.00, "2026-11-03", 1),
(6, 3, "8+",  8.50, "2026-11-03", 1),
(7, 3, "5",   5.00, "2026-11-03", 1),
(3, 4, "8",   8.00, "2026-11-10", 1),
(5, 4, "6+",  6.50, "2026-11-10", 1),
(6, 4, "9",   9.00, "2026-11-10", 1),
(7, 4, "7",   7.00, "2026-11-10", 1);

/* EVENTS
   event_type_id: 1 = Ritardo breve, 2 = Ritardo, 3 = Uscita anticipata */
INSERT INTO EVENT (date, note, student_id, event_type_id)
VALUES
("2026-09-15 10:05:00", "Arrivato in ritardo di 5 minuti alla lezione di informatica", 5, 1),
("2026-10-05 11:20:00", "Arrivato in ritardo alla lezione di matematica", 7, 2),
("2026-11-20 10:45:00", "Uscito prima della fine della lezione di inglese", 7, 3);


/* COMMUNICATIONS */
INSERT INTO COMMUNICATION (date, title, description, institute_id)
VALUES
("2026-09-01", "Inizio anno scolastico", "Il primo giorno di lezione è lunedì 14 settembre alle ore 8:00.", 1),
("2026-12-10", "Pausa invernale", "Le lezioni sono sospese dal 23 dicembre al 6 gennaio. Buone feste a tutti.", 1);

/* COMMUNICATION RECIPIENTS */
INSERT INTO COMMUNICATION_RECIPIENT (communication_id, student_id, already_read)
VALUES
(1, 3, true),
(1, 5, true),
(1, 6, false),
(1, 7, false),
(2, 3, false),
(2, 5, false),
(2, 6, false),
(2, 7, false);
