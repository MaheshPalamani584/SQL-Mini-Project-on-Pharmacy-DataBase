CREATE DATABASE PHARMACY;
SHOW DATABASES;
USE PHARMACY;

CREATE TABLE tablets(
tablet_ID INT PRIMARY KEY,
NAME VARCHAR(100),
Weight VARCHAR(100),
Disease VARCHAR(50),
Symptom VARCHAR(100)
);

INSERT INTO tablets (tablet_ID,NAME,Weight,Disease,Symptom )
VALUES

(1,'Dolo 650','650 mg','Fever','High Fever'),
(2,'Paracetamol','500 mg','Fever','High Fever'),
(3,'Cetirizine','10 mg','Allergy','Sneezing'),
(4,'Azithromycin','500 mg','Infection','Cough'),
(5,'Pantoprazole','40 mg','Acidity','Heartburn'),
(6,'Metformin','500 mg','Diabetes','High Sugar'),
(7,'Aspirin','75 mg','Heart Disease','Chest Pain'),
(8,'Amoxicillin','500 mg','Bacterial Infection','Cough'),
(9,'ORS','200 ml','Dehydration','Weakness'),
(10,'Crocin','500 mg','Fever','High Fever');

SELECT *FROM tablets;
ALTER TABLE tablets RENAME column Disease TO Used_for;
ALTER TABLE tablets RENAME column Symptom TO Occurs_due_to;
SELECT tablet_ID,NAME FROM tablets WHERE Occurs_due_to IN (SELECT Occurs_due_to FROM tablets GROUP BY Occurs_due_to HAVING COUNT(*)>1 );

SELECT tablet_ID,NAME FROM tablets WHERE Occurs_due_to ='High Fever';
UPDATE tablets SET Weight='80 mg' WHERE tablet_ID=7;
TRUNCATE TABLE tablets;
DROP TABLE tablets;

