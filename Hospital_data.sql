use hospital;
INSERT INTO hospitals VALUE (1,"Accident", "Samarth Hospital","Mumbai Maharashtra");
INSERT INTO hospitals VALUE (2,"Psychiatric", "Daycare Hospital","Dublin Columbus");
INSERT INTO hospitals VALUE (3,"ENT", "Lilavati Hospital","Delhi sarojini Nagar");
INSERT INTO hospitals VALUE (4,"Cancer", "Mount Carmel Hospital","Ahemdabad gandhinagar");
INSERT INTO hospitals VALUE (5,"Children care", "Raksha Hospital","Kolkata");
INSERT INTO hospitals VALUE (6,"Maternity Care", "Jivan Hospital","Texas New Jersy");
INSERT INTO hospitals VALUE (7,"Maternity Care", "Sandarbh Hospital","Cincinati Columbus");
INSERT INTO hospitals VALUE (8,"Cancer", "Revital Hospital","Nashik Maharashtra");
INSERT INTO hospitals VALUE (9,"Accident", "Caretaker Hospital","Patan Gujrat");
INSERT INTO hospitals VALUE (10,"ENT", "Your Hospital","Washington DC");

INSERT INTO departments VALUE (11, 1, "radiology","Mumbai",01, "9:00AM TO 5:00 PM ");
INSERT INTO departments VALUE (12, 2, "Cardiology","Columbus",02, "9:00AM TO 5:00 PM ");
INSERT INTO departments VALUE (13, 3, "gastrology","sarojini Nagar",03, "9:00AM TO 5:00 PM ");
INSERT INTO departments VALUE (14, 4, "neurology","Gandhinagar",01, "9:00AM TO 5:00 PM ");
INSERT INTO departments VALUE (15, 5, "biology","kolkata",04, "9:00AM TO 5:00 PM ");
INSERT INTO departments VALUE (16, 6, "Orthopedics","New jersy",08, "9:00AM TO 5:00 PM ");
INSERT INTO departments VALUE (17, 7, "General Surgery","cincinati",01, "9:00AM TO 5:00 PM ");
INSERT INTO departments VALUE (18, 8, "Pediatrics","nashik",03, "9:00AM TO 5:00 PM ");
INSERT INTO departments VALUE (19, 9, "Oncology","patan",07, "9:00AM TO 5:00 PM ");
INSERT INTO departments VALUE (20, 10, "Nephrology","WashingtonDC",06, "9:00AM TO 5:00 PM ");

INSERT INTO doctors VALUE (21, 1, 11, "Elon", "Ear surgery", 100000, '2026-12-2');
INSERT INTO doctors VALUE (22, 2, 12, "sagar", "nose surgery", 120000, '2025-11-26');
INSERT INTO doctors VALUE (23, 3, 13, "darshan", "skin surgery", 90000, '2024-12-20');
INSERT INTO doctors VALUE (24, 4, 14, "nikunj", "thai surgery", 103000, '2015-8-15');
INSERT INTO doctors VALUE (25, 5, 15, "meet", "eye surgery", 110000, '2000-7-11');
INSERT INTO doctors VALUE (26, 6, 16, "babu", "dental surgery", 100500, '2026-2-1');
INSERT INTO doctors VALUE (27, 7, 17, "rihana", "Ear surgery", 100500, '2023-9-9');
INSERT INTO doctors VALUE (28, 8, 18, "justin", "bone surgery", 100000, '2022-5-31');
INSERT INTO doctors VALUE (29, 9, 19, "mark", "eye surgery", 105000, '2021-12-27');
INSERT INTO doctors VALUE (30, 10, 20, "sam", "Ear surgery", 100900, '2014-1-2'); 

INSERT INTO patients VALUE (31, "Bhaskar", "Male", "1998-1-6", "Hdrabad", 123456);
INSERT INTO patients VALUE (32, "Salman", "Male", "1946-12-8", "Mumbai", 654321);
INSERT INTO patients VALUE (33, "Aksha", "Female", "1960-11-12", "Columbus", 321456);
INSERT INTO patients VALUE (34, "Priti", "Female", "1999-10-30", "Dublin", 123654);
INSERT INTO patients VALUE (35, "Kalin", "Male", "1990-1-31", "Delhi", 678543);
INSERT INTO patients VALUE (36, "Orrey", "Other", "1988-6-6", "Lahor", 135790);
INSERT INTO patients VALUE (37, "Swar", "Male", "1978-9-9", "Jaipur", 123098);
INSERT INTO patients VALUE (38, "Kriti", "Female", "1957-4-3", "nashik", 907654);
INSERT INTO patients VALUE (39, "Jethalal", "Male", "1972-1-2", "Hdrabad", 096543);
INSERT INTO patients VALUE (40, "Modi", "Male", "1958-7-8", "Hdrabad", 112266);

INSERT INTO appointment VALUE (1, "2026-12-10 8:00", 21, 36, "Completed");
INSERT INTO appointment VALUE (2, "2026-12-10 8:30", 22, 33, "Scheduled");
INSERT INTO appointment VALUE (3, "2026-12-10 9:00", 25, 31, "Cancelled");
INSERT INTO appointment VALUE (4, "2026-12-10 9:30", 26, 32, "Scheduled");
INSERT INTO appointment VALUE (5, "2026-12-10 10:00", 21, 39, "Scheduled");
INSERT INTO appointment VALUE (6, "2026-12-10 10:30", 28, 37, "Scheduled");
INSERT INTO appointment VALUE (7, "2026-12-10 11:00", 21, 35, "Cancelled");
INSERT INTO appointment VALUE (8, "2026-12-10 11:30", 29, 40, "Scheduled");
INSERT INTO appointment VALUE (9, "2026-12-10 12:00", 22, 38, "Scheduled");
INSERT INTO appointment VALUE (10, "2026-12-10 12:30", 21, 34, "Scheduled");

