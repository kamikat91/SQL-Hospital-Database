DROP TABLE IF EXISTS TNursesAppointments;
DROP TABLE IF EXISTS TAppointments;
DROP TABLE IF EXISTS TPatients;
DROP TABLE IF EXISTS TNurses;
DROP TABLE IF EXISTS TDoctors;

CREATE TABLE TPatients
(
    intPatientsID INTEGER PRIMARY KEY,
    strFirstName       TEXT NOT NULL,
    strLastName        TEXT NOT NULL,
    strAddress         TEXT NOT NULL,
	strzipcode			TEXT NOT NULL,
    intAge            TEXT NOT NULL,
    strSSN          TEXT NOT NULL,
    strEmail            TEXT NOT NULL,
	strInsuranceCompany TEXT NOT NULL,
	strEmergancyPhoneNumber      TEXT NOT NULL,
    strPhoneNumber      TEXT NOT NULL
);

CREATE TABLE TNurses
(
    intNursesID INTEGER PRIMARY KEY,
    strFirstName       TEXT NOT NULL,
    strLastName        TEXT NOT NULL,
    strAddress         TEXT NOT NULL,
    dtmDateOfHire      TEXT NOT NULL,
	dtmDateOfTermination      TEXT NOT NULL,
	dtmDateBoardExamsPassed      TEXT NOT NULL
);

CREATE TABLE TDoctors
(
    intDoctorsID INTEGER PRIMARY KEY,
    strFirstName       TEXT NOT NULL,
    strLastName        TEXT NOT NULL,
    strAddress         TEXT NOT NULL,
    dtmDateOfHire      TEXT NOT NULL,
	dtmDateOfTermination      TEXT NOT NULL,
	dtmDateBoardExamsPassed      TEXT NOT NULL
);

CREATE TABLE TAppointments
(
    intAppointmentID INTEGER PRIMARY KEY,
	strReasonForAppointment TEXT NOT NULL,
    dtmDateOfHappening      TEXT NOT NULL,
	dtmFollowUpAppointment     TEXT NOT NULL,
	strDiagnosis TEXT NOT NULL,
	intDoctorsID INTEGER NOT NULL,
	intPatientsID INTEGER NOT NULL,
	FOREIGN KEY (intPatientsID)
			REFERENCES TPatients(intPatientsID),
	FOREIGN KEY (intDoctorsID)
			REFERENCES TDoctors(intDoctorsID)
);

CREATE TABLE TNursesAppointments
(
	intNursesAppointments INTEGER PRIMARY KEY,
    intNursesID INTEGER NOT NULL,
    intAppointmentID INTEGER NOT NULL,
	FOREIGN KEY (intNursesID)
			REFERENCES TNurses(intNursesID),
	FOREIGN KEY (intAppointmentID)
			REFERENCES TAppointments(intAppointmentID)
);

INSERT INTO TPatients
(intPatientsID, strFirstName, strLastName, strAddress, strzipcode, intAge, strInsuranceCompany, strSSN, strEmail, strPhoneNumber, strEmergancyPhoneNumber)
VALUES
(1, 'Dave', 'Strans', '1234 avenue', '45033', 23, 'steadyinsurance', '99903456', 'davestrans@gmail.com', '513-912-345', '513-888-321' ),
(2, 'John', 'Edwards', '5678 road', '45992', 20, 'carefulinsurance', '99967893', 'johnedwards@gmail.com', '513-091-772', '513-999-123'),
(3, 'Rose', 'Lalorie', '9012 drive', '56780', 22, 'familyloveinsurance', '99912345', 'roselalorie@gmail.com', '513-123-456', '513-098-765'),
(4, 'Jeramy', 'Elbertson', '0987 lane', '32567', 40, 'jollyinsurance', '99948790', 'jeramyelbertson@gmail.com', '513-124-568', '513-111-222'),
(5, 'Holly', 'Harrison', '1029 gates', '45992', 38, 'twotimeinssurance', '99966677', 'hollyharrison@gmail.com', '513-222-999', '513-232-454');

INSERT INTO TNurses
(intNursesID, strFirstName, strLastName, strAddress, dtmDateOfHire, dtmDateOfTermination, dtmDateBoardExamsPassed)
VALUES
(1, 'Jade', 'English', '4321 avenue', '2009-04-13', '2016-04-13', '2008-04-13'),
(2, 'Maria', 'Lopez', '128 Oak Street', '2010-06-15', '2018-09-20', '2009-05-10'),
(3, 'Daniel', 'Carter', '77 Maple Drive', '2012-01-09', '2019-10-25', '2011-03-22'),
(4, 'Ashley', 'Turner', '904 Pine Lane', '2015-08-12', '2020-12-25', '2014-06-30'),
(5, 'Kevin', 'Patel', '311 River Road', '2011-11-03', '2017-04-28', '2010-09-14');

INSERT INTO TDoctors
(intDoctorsID, strFirstName, strLastName, strAddress, dtmDateOfHire, dtmDateOfTermination, dtmDateBoardExamsPassed)
VALUES
(1, 'Michael', 'Adams', '120 Elm Street', '2007-03-15', '2015-07-10', '2006-02-20'),
(2, 'Sarah', 'Mitchell', '45 Oak Avenue', '2010-09-01', '2020-06-13', '2009-06-18'),
(3, 'David', 'Nguyen', '889 Lake Drive', '2013-01-12', '2021-10-31', '2012-04-30'),
(4, 'Laura', 'Bennett', '300 Pine Street', '2011-05-22', '2019-03-14', '2010-03-05'),
(5, 'James', 'Walker', '77 Sunset Blvd', '2016-08-19', '2024-08-02', '2015-06-11');

INSERT INTO TAppointments
(intAppointmentID, dtmDateOfHappening, strReasonForAppointment, intDoctorsID, intPatientsID, strDiagnosis, dtmFollowUpAppointment)
VALUES
(1, '2023-01-10', 'Annual Checkup', 1, 1, 'Healthy', '2024-01-10'),
(2, '2023-02-14', 'Flu Symptoms', 2, 2, 'Influenza', '2023-02-21'),
(3, '2023-03-05', 'Back Pain', 3, 3, 'Muscle Strain', '2023-03-20'),
(4, '2023-04-18', 'Skin Rash', 4, 4, 'Dermatitis', '2023-05-02'),
(5, '2023-05-11', 'Headache', 5, 5, 'Migraine', '2023-05-25');

INSERT INTO TNursesAppointments
(intNursesAppointments, intNursesID, intAppointmentID)
VALUES
(1, 1, 1),
(2, 2, 1),
(3, 3, 2),
(4, 4, 3),
(5, 5, 4);

-- -------------------------------------------------------------

SELECT *
FROM TPatients

SELECT *
FROM TPatients
WHERE strzipcode = '45992'

SELECT strFirstName, strLastName
FROM TPatients JOIN TAppointments
ON TPatients.intPatientsID = TAppointments.intPatientsID
WHERE dtmDateOfHappening < '2023-04-01'

SELECT TPatients.strFirstName, TPatients.strLastName
FROM TPatients 
JOIN TAppointments
	ON TPatients.intPatientsID = TAppointments.intPatientsID
JOIN TNursesAppointments
	ON TAppointments.intAppointmentID = TNursesAppointments.intAppointmentID
JOIN TNurses
	ON TNurses.intNursesID = TNursesAppointments.intNursesID
WHERE TNurses.strFirstName = 'Ashley' AND TNurses.strLastName = 'Turner'

SELECT TPatients.strFirstName, TPatients.strLastName
FROM TPatients 
JOIN TAppointments
	ON TPatients.intPatientsID = TAppointments.intPatientsID
JOIN TDoctors
	ON TDoctors.intDoctorsID = TAppointments.intDoctorsID
WHERE TDoctors.strFirstName = 'James' AND TDoctors.strLastName = 'Walker'