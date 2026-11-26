
USE CharterOps;
GO

-- =============================================
-- CHARTEROPS SAMPLE DATA
-- =============================================

-- AIRPORTS
SET IDENTITY_INSERT dbo.AIRPORT ON;

INSERT INTO dbo.AIRPORT
(AIRPORT_ID, ICAO_CODE, IATA_CODE, NAME, CITY, COUNTRY, LATITUDE, LONGITUDE)
VALUES
(1, 'KPTK', 'PTK', 'Oakland County International Airport', 'Waterford', 'United States', 42.665000, -83.420000),
(2, 'KDTW', 'DTW', 'Detroit Metropolitan Wayne County Airport', 'Detroit', 'United States', 42.212400, -83.353400),
(3, 'KMDW', 'MDW', 'Chicago Midway International Airport', 'Chicago', 'United States', 41.786800, -87.752200),
(4, 'KBNA', 'BNA', 'Nashville International Airport', 'Nashville', 'United States', 36.126300, -86.677400),
(5, 'CYYZ', 'YYZ', 'Toronto Pearson International Airport', 'Toronto', 'Canada', 43.677700, -79.624800),
(6, 'KORD', 'ORD', 'Chicago O Hare International Airport', 'Chicago', 'United States', 41.974200, -87.907300),
(7, 'KATL', 'ATL', 'Hartsfield Jackson Atlanta International Airport', 'Atlanta', 'United States', 33.640700, -84.427700),
(8, 'KMIA', 'MIA', 'Miami International Airport', 'Miami', 'United States', 25.795900, -80.287000),
(9, 'KBOS', 'BOS', 'Boston Logan International Airport', 'Boston', 'United States', 42.365600, -71.009600),
(10, 'CYUL', 'YUL', 'Montreal Trudeau International Airport', 'Montreal', 'Canada', 45.470600, -73.740800);

SET IDENTITY_INSERT dbo.AIRPORT OFF;
GO

-- AIRCRAFT
SET IDENTITY_INSERT dbo.AIRCRAFT ON;

INSERT INTO dbo.AIRCRAFT
(AIRCRAFT_ID, TAIL_NUMBER, AIRCRAFT_TYPE, SEAT_CAPACITY, MANUFACTURER, MODEL_YEAR)
VALUES
(1, 'DEMO-001', 'Citation CJ3', 8, 'Cessna', 2020),
(2, 'DEMO-002', 'Learjet 45', 9, 'Bombardier', 2018),
(3, 'DEMO-003', 'PC-12', 8, 'Pilatus', 2021),
(4, 'DEMO-004', 'King Air 350', 9, 'Beechcraft', 2019),
(5, 'DEMO-005', 'Citation XLS+', 9, 'Cessna', 2022),
(6, 'DEMO-006', 'Phenom 300', 8, 'Embraer', 2021),
(7, 'DEMO-007', 'Challenger 350', 10, 'Bombardier', 2023),
(8, 'DEMO-008', 'HondaJet Elite', 6, 'Honda Aircraft', 2022);

SET IDENTITY_INSERT dbo.AIRCRAFT OFF;
GO

-- PASSENGERS
SET IDENTITY_INSERT dbo.PASSENGER ON;

INSERT INTO dbo.PASSENGER
(PASSENGER_ID, FIRST_NAME, LAST_NAME, EMAIL, PHONE)
VALUES
(1, 'Olivia', 'Carter', 'olivia.carter@example.com', '555-0101'),
(2, 'Ethan', 'Mitchell', 'ethan.mitchell@example.com', '555-0102'),
(3, 'Sophia', 'Bennett', 'sophia.bennett@example.com', '555-0103'),
(4, 'Noah', 'Parker', 'noah.parker@example.com', '555-0104'),
(5, 'Ava', 'Collins', 'ava.collins@example.com', '555-0105'),
(6, 'Liam', 'Foster', 'liam.foster@example.com', '555-0106'),
(7, 'Mia', 'Reed', 'mia.reed@example.com', '555-0107'),
(8, 'Lucas', 'Morgan', 'lucas.morgan@example.com', '555-0108'),
(9, 'Amelia', 'Brooks', 'amelia.brooks@example.com', '555-0109'),
(10, 'James', 'Hayes', 'james.hayes@example.com', '555-0110'),
(11, 'Charlotte', 'Price', 'charlotte.price@example.com', '555-0111'),
(12, 'Benjamin', 'Turner', 'benjamin.turner@example.com', '555-0112'),
(13, 'Harper', 'Nelson', 'harper.nelson@example.com', '555-0113'),
(14, 'Daniel', 'Adams', 'daniel.adams@example.com', '555-0114'),
(15, 'Evelyn', 'Mitchell', 'evelyn.mitchell@example.com', '555-0115'),
(16, 'Henry', 'Phillips', 'henry.phillips@example.com', '555-0116'),
(17, 'Grace', 'Roberts', 'grace.roberts@example.com', '555-0117'),
(18, 'Alexander', 'Brooks', 'alexander.brooks@example.com', '555-0118');

SET IDENTITY_INSERT dbo.PASSENGER OFF;
GO


-- =============================================
-- CREW
-- =============================================

SET IDENTITY_INSERT dbo.CREW ON;

INSERT INTO dbo.CREW
(CREW_ID, FIRST_NAME, LAST_NAME, LICENSE_NUMBER, CREW_ROLE)
VALUES
(1, 'Robert', 'Hayes', 'DEMO-LIC-001', 'PILOT'),
(2, 'William', 'Foster', 'DEMO-LIC-002', 'COPILOT'),
(3, 'Jennifer', 'Brooks', 'DEMO-LIC-003', 'FLIGHT ATTENDANT'),
(4, 'Thomas', 'Reed', 'DEMO-LIC-004', 'PILOT'),
(5, 'Amanda', 'Price', 'DEMO-LIC-005', 'FLIGHT ATTENDANT'),
(6, 'Christopher', 'Morgan', 'DEMO-LIC-006', 'AIR MARSHAL'),
(7, 'Rebecca', 'Collins', 'DEMO-LIC-007', 'COPILOT'),
(8, 'Matthew', 'Turner', 'DEMO-LIC-008', 'FLIGHT ATTENDANT'),
(9, 'Steven', 'Bennett', 'DEMO-LIC-009', 'PILOT'),
(10, 'Rachel', 'Adams', 'DEMO-LIC-010', 'COPILOT'),
(11, 'Kevin', 'Nelson', 'DEMO-LIC-011', 'FLIGHT ATTENDANT'),
(12, 'Michelle', 'Carter', 'DEMO-LIC-012', 'PILOT'),
(13, 'Brian', 'Mitchell', 'DEMO-LIC-013', 'COPILOT'),
(14, 'Stephanie', 'Perez', 'DEMO-LIC-014', 'FLIGHT ATTENDANT'),
(15, 'Eric', 'Roberts', 'DEMO-LIC-015', 'PILOT'),
(16, 'Nicole', 'Phillips', 'DEMO-LIC-016', 'COPILOT');

SET IDENTITY_INSERT dbo.CREW OFF;
GO

-- =============================================
-- FLIGHTS
-- =============================================

SET IDENTITY_INSERT dbo.FLIGHT ON;

INSERT INTO dbo.FLIGHT
(FLIGHT_ID, FLIGHT_NUMBER, ORIGIN_AIRPORT_ID,
 DESTINATION_AIRPORT_ID, DEPARTURE_DATETIME,
 ARRIVAL_DATETIME, AIRCRAFT_ID)
VALUES
(1, 'CHR1001', 1, 3, '2026-12-05T08:00:00', '2026-12-05T09:15:00', 1),
(2, 'CHR1002', 2, 4, '2026-12-06T10:30:00', '2026-12-06T12:00:00', 2),
(3, 'CHR1003', 1, 5, '2026-12-07T14:00:00', '2026-12-07T15:10:00', 3),
(4, 'CHR1004', 3, 2, '2026-12-08T16:00:00', '2026-12-08T17:15:00', 1),
(5, 'CHR1005', 1, 4, '2026-12-09T08:30:00', '2026-12-09T10:00:00', 5),
(6, 'CHR1006', 2, 3, '2026-12-10T11:00:00', '2026-12-10T12:15:00', 6),
(7, 'CHR1007', 4, 5, '2026-12-11T13:00:00', '2026-12-11T15:00:00', 7),
(8, 'CHR1008', 5, 1, '2026-12-12T16:00:00', '2026-12-12T17:15:00', 8);

SET IDENTITY_INSERT dbo.FLIGHT OFF;
GO


-- =============================================
-- BOOKINGS
-- =============================================

SET IDENTITY_INSERT dbo.BOOKING ON;

INSERT INTO dbo.BOOKING
(BOOKING_ID, PASSENGER_ID, FLIGHT_ID, SEAT_NUMBER)
VALUES
(1, 1, 1, '1A'),
(2, 2, 1, '1B'),
(3, 3, 1, '2A'),
(4, 4, 2, '1A'),
(5, 5, 2, '1B'),
(6, 6, 3, '1A'),
(7, 7, 3, '1B'),
(8, 8, 4, '1A'),
(9, 9, 4, '2A'),
(10, 10, 5, '1A'),
(11, 11, 5, '1B'),
(12, 12, 5, '2A'),
(13, 13, 6, '1A'),
(14, 14, 6, '1B'),
(15, 15, 7, '1A'),
(16, 16, 7, '1B'),
(17, 17, 8, '1A'),
(18, 18, 8, '2A');

SET IDENTITY_INSERT dbo.BOOKING OFF;
GO

-- =============================================
-- CREW ASSIGNMENTS
-- =============================================

INSERT INTO dbo.ASSIGNMENT
(FLIGHT_ID, CREW_ID, DUTY_ROLE)
VALUES
(1, 1, 'PILOT'),
(1, 2, 'COPILOT'),
(1, 3, 'FLIGHT ATTENDANT'),

(2, 4, 'PILOT'),
(2, 5, 'FLIGHT ATTENDANT'),
(2, 7, 'COPILOT'),

(3, 1, 'PILOT'),
(3, 2, 'COPILOT'),
(3, 6, 'AIR MARSHAL'),

(4, 4, 'PILOT'),
(4, 7, 'COPILOT'),
(4, 8, 'FLIGHT ATTENDANT'),

(5, 9, 'PILOT'),
(5, 10, 'COPILOT'),
(5, 11, 'FLIGHT ATTENDANT'),

(6, 12, 'PILOT'),
(6, 13, 'COPILOT'),
(6, 14, 'FLIGHT ATTENDANT'),

(7, 11, 'FLIGHT ATTENDANT'),
(7, 15, 'PILOT'),
(7, 16, 'COPILOT'),

(8, 9, 'PILOT'),
(8, 10, 'COPILOT'),
(8, 14, 'FLIGHT ATTENDANT');

GO

PRINT 'CharterOps sample data inserted successfully.';
GO
