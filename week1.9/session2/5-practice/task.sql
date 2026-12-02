.headers on
.mode column
PRAGMA foreign_keys = ON;
DROP TABLE IF EXISTS Staff;    -- Staff first: it points at Branch
DROP TABLE IF EXISTS Branch;

CREATE TABLE Branch (
    branch_id  INTEGER PRIMARY KEY,
    street     TEXT NOT NULL,
    city       TEXT NOT NULL,
    postcode   TEXT NOT NULL
);
INSERT INTO Branch (branch_id, street, city, postcode)
VALUES (1,'Shaw Lane','Leeds','LS6 5UL');

CREATE TABLE Staff (
    staff_id  INTEGER PRIMARY KEY,
    name      TEXT NOT NULL,
    role      TEXT CHECK (role IN ('Manager', 'Cashier')),
    branch    INTEGER,
    FOREIGN KEY (branch) REFERENCES Branch(branch_id)
);
INSERT INTO Staff (staff_id, name, role, branch)
VALUES (101, 'Tom', NULL, NULL);

UPDATE Staff SET role = 'Manager' WHERE staff_id = 101;
UPDATE Staff SET branch = 1 WHERE staff_id = 101;

INSERT INTO Staff (staff_id, name, role, branch)
VALUES (102, 'Jim', NULL, NULL);

UPDATE Staff SET role = 'Cashier' WHERE staff_id = 102;
UPDATE Staff SET branch = 1 WHERE staff_id = 102;

INSERT INTO Branch (branch_id, street, city, postcode)
VALUES (2, 'Briggate', 'Leeds', 'LS1 6HD');

INSERT INTO Staff (staff_id, name, role, branch)
VALUES (103, 'Sarah', 'Manager', 2);

INSERT INTO Staff (staff_id, name, role, branch)
VALUES (104, 'Raj', 'Cashier', 2);

--branch_id
INSERT INTO Branch (branch_id, street, city, postcode)
VALUES (1, 'Test St', 'Leeds', 'LS1 1AA');

--NULL city
INSERT INTO Branch (branch_id, street, city, postcode)
VALUES (3, 'Test St', NULL, 'LS1 1AA');

--list all staff that are managers
SELECT * FROM Staff WHERE role = 'Manager';

-- list all staff at a single branch
SELECT * FROM Staff WHERE branch = 1;