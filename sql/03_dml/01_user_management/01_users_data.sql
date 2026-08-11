/*
===============================================================================
Project      : PostgreSQL Workbench
Module       : User Management
Script       : 01_users_data.sql
Description  : Inserts sample users for development and SQL practice.
===============================================================================
*/

INSERT INTO users (
    first_name,
    last_name,
    email,
    phone,
    password_hash,
    status
)
VALUES
('Rahul','Sharma','rahul.sharma@example.com','+919800000001','$2b$12$samplehash001','ACTIVE'),
('Priya','Reddy','priya.reddy@example.com','+919800000002','$2b$12$samplehash002','ACTIVE'),
('Arjun','Kumar','arjun.kumar@example.com', '+919800000003','$2b$12$samplehash003','ACTIVE'),
('Sneha','Patel','sneha.patel@example.com','+919800000004','$2b$12$samplehash004','INACTIVE'),
('Vikram','Rao','vikram.rao@example.com', '+919800000005','$2b$12$samplehash005','BLOCKED'),
('Aarav', 'Mehta', 'aarav.mehta@example.com', '+919800000006', '$2b$12$samplehash006', 'ACTIVE'),
('Ananya', 'Singh', 'ananya.singh@example.com', '+919800000007', '$2b$12$samplehash007', 'ACTIVE'),
('Aditya', 'Verma', 'aditya.verma@example.com', '+919800000008', '$2b$12$samplehash008', 'ACTIVE'),
('Isha', 'Nair', 'isha.nair@example.com', '+919800000009', '$2b$12$samplehash009', 'ACTIVE'),
('Rohan', 'Gupta', 'rohan.gupta@example.com', '+919800000010', '$2b$12$samplehash010', 'INACTIVE'),

('Kavya', 'Iyer', 'kavya.iyer@example.com', '+919800000011', '$2b$12$samplehash011', 'ACTIVE'),
('Karan', 'Malhotra', 'karan.malhotra@example.com', '+919800000012', '$2b$12$samplehash012', 'ACTIVE'),
('Neha', 'Joshi', 'neha.joshi@example.com', '+919800000013', '$2b$12$samplehash013', 'ACTIVE'),
('Rahul', 'Kapoor', 'rahul.kapoor@example.com', '+919800000014', '$2b$12$samplehash014', 'BLOCKED'),
('Pooja', 'Agarwal', 'pooja.agarwal@example.com', '+919800000015', '$2b$12$samplehash015', 'ACTIVE'),

('Vivek', 'Mishra', 'vivek.mishra@example.com', '+919800000016', '$2b$12$samplehash016', 'ACTIVE'),
('Snehal', 'Shah', 'snehal.shah@example.com', '+919800000017', '$2b$12$samplehash017', 'ACTIVE'),
('Nikhil', 'Bose', 'nikhil.bose@example.com', '+919800000018', '$2b$12$samplehash018', 'INACTIVE'),
('Meera', 'Menon', 'meera.menon@example.com', '+919800000019', '$2b$12$samplehash019', 'ACTIVE'),
('Sanjay', 'Pillai', 'sanjay.pillai@example.com', '+919800000020', '$2b$12$samplehash020', 'ACTIVE'),

('Divya', 'Rao', 'divya.rao@example.com', '+919800000021', '$2b$12$samplehash021', 'ACTIVE'),
('Manish', 'Saxena', 'manish.saxena@example.com', '+919800000022', '$2b$12$samplehash022', 'ACTIVE'),
('Swati', 'Chopra', 'swati.chopra@example.com', '+919800000023', '$2b$12$samplehash023', 'BLOCKED'),
('Amit', 'Yadav', 'amit.yadav@example.com', '+919800000024', '$2b$12$samplehash024', 'ACTIVE'),
('Riya', 'Desai', 'riya.desai@example.com', '+919800000025', '$2b$12$samplehash025', 'ACTIVE'),

('Varun', 'Kulkarni', 'varun.kulkarni@example.com', '+919800000026', '$2b$12$samplehash026', 'ACTIVE'),
('Nandini', 'Krishnan', 'nandini.krishnan@example.com', '+919800000027', '$2b$12$samplehash027', 'ACTIVE'),
('Akash', 'Bhat', 'akash.bhat@example.com', '+919800000028', '$2b$12$samplehash028', 'INACTIVE'),
('Shreya', 'Das', 'shreya.das@example.com', '+919800000029', '$2b$12$samplehash029', 'ACTIVE'),
('Siddharth', 'Jain', 'siddharth.jain@example.com', '+919800000030', '$2b$12$samplehash030', 'ACTIVE'),

('Tanvi', 'Patil', 'tanvi.patil@example.com', '+919800000031', '$2b$12$samplehash031', 'ACTIVE'),
('Rakesh', 'Shetty', 'rakesh.shetty@example.com', '+919800000032', '$2b$12$samplehash032', 'ACTIVE'),
('Aditi', 'Sinha', 'aditi.sinha@example.com', '+919800000033', '$2b$12$samplehash033', 'ACTIVE'),
('Mohit', 'Arora', 'mohit.arora@example.com', '+919800000034', '$2b$12$samplehash034', 'BLOCKED'),
('Simran', 'Kaur', 'simran.kaur@example.com', '+919800000035', '$2b$12$samplehash035', 'ACTIVE'),

('Harsh', 'Vardhan', 'harsh.vardhan@example.com', '+919800000036', '$2b$12$samplehash036', 'ACTIVE'),
('Deepika', 'Reddy', 'deepika.reddy@example.com', '+919800000037', '$2b$12$samplehash037', 'ACTIVE'),
('Abhishek', 'Tiwari', 'abhishek.tiwari@example.com', '+919800000038', '$2b$12$samplehash038', 'INACTIVE'),
('Lakshmi', 'Krishna', 'lakshmi.krishna@example.com', '+919800000039', '$2b$12$samplehash039', 'ACTIVE'),
('Yash', 'Agarwal', 'yash.agarwal@example.com', '+919800000040', '$2b$12$samplehash040', 'ACTIVE'),

('Nisha', 'Bansal', 'nisha.bansal@example.com', '+919800000041', '$2b$12$samplehash041', 'ACTIVE'),
('Suresh', 'Nayak', 'suresh.nayak@example.com', '+919800000042', '$2b$12$samplehash042', 'ACTIVE'),
('Pallavi', 'Rangan', 'pallavi.rangan@example.com', '+919800000043', '$2b$12$samplehash043', 'ACTIVE'),
('Rajat', 'Choudhary', 'rajat.choudhary@example.com', '+919800000044', '$2b$12$samplehash044', 'BLOCKED'),
('Bhavna', 'Thakur', 'bhavna.thakur@example.com', '+919800000045', '$2b$12$samplehash045', 'ACTIVE'),

('Gaurav', 'Sethi', 'gaurav.sethi@example.com', '+919800000046', '$2b$12$samplehash046', 'ACTIVE'),
('Preeti', 'Sharma', 'preeti.sharma@example.com', '+919800000047', '$2b$12$samplehash047', 'ACTIVE'),
('Naveen', 'Reddy', 'naveen.reddy@example.com', '+919800000048', '$2b$12$samplehash048', 'INACTIVE'),
('Komal', 'Gupta', 'komal.gupta@example.com', '+919800000049', '$2b$12$samplehash049', 'ACTIVE'),
('Tarun', 'Mehra', 'tarun.mehra@example.com', '+919800000050', '$2b$12$samplehash050', 'ACTIVE'),

('Madhuri', 'Rao', 'madhuri.rao@example.com', '+919800000051', '$2b$12$samplehash051', 'ACTIVE'),
('Anil', 'Kumar', 'anil.kumar@example.com', '+919800000052', '$2b$12$samplehash052', 'ACTIVE'),
('Pavani', 'Reddy', 'pavani.reddy@example.com', '+919800000053', '$2b$12$samplehash053', 'ACTIVE'),
('Vishal', 'Sharma', 'vishal.sharma@example.com', '+919800000054', '$2b$12$samplehash054', 'BLOCKED'),
('Sonia', 'Mathew', 'sonia.mathew@example.com', '+919800000055', '$2b$12$samplehash055', 'ACTIVE');