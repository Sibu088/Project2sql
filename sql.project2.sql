-- Database: contacts_db (Assuming PostgreSQL)

-- Drop tables if they exist (for re-running the script)
DROP TABLE IF EXISTS contact_seeking;
DROP TABLE IF EXISTS contact_interests;
DROP TABLE IF EXISTS my_contacts;
DROP TABLE IF EXISTS seeking;
DROP TABLE IF EXISTS interests;
DROP TABLE IF EXISTS zip_codes;

-- Create zip_codes table
-- zip_code is natural key (PK), with CHECK constraint for exactly 4 digits
CREATE TABLE zip_codes (
    zip_code VARCHAR(4) PRIMARY KEY,
    city VARCHAR(50) NOT NULL,
    province VARCHAR(50) NOT NULL,
    CONSTRAINT check_zip_code CHECK (length(zip_code) = 4 AND zip_code ~ '^[0-9]{4}$')
);

-- Insert data for all 9 provinces with two cities each (using example South African provinces and made-up/real-inspired 4-digit zip codes)
INSERT INTO zip_codes (zip_code, city, province) VALUES
('6000', 'Port Elizabeth', 'Eastern Cape'),
('5200', 'East London', 'Eastern Cape'),
('9300', 'Bloemfontein', 'Free State'),
('9460', 'Welkom', 'Free State'),
('2000', 'Johannesburg', 'Gauteng'),
('0001', 'Pretoria', 'Gauteng'),
('4000', 'Durban', 'KwaZulu-Natal'),
('3200', 'Pietermaritzburg', 'KwaZulu-Natal'),
('0700', 'Polokwane', 'Limpopo'),
('0850', 'Tzaneen', 'Limpopo'),
('1200', 'Nelspruit', 'Mpumalanga'),
('1035', 'Witbank', 'Mpumalanga'),
('2745', 'Mahikeng', 'North West'),
('0300', 'Rustenburg', 'North West'),
('8300', 'Kimberley', 'Northern Cape'),
('8800', 'Upington', 'Northern Cape'),
('8000', 'Cape Town', 'Western Cape'),
('6530', 'George', 'Western Cape');

-- Create interests table
CREATE TABLE interests (
    interest VARCHAR(50) PRIMARY KEY
);

-- Insert sample interests
INSERT INTO interests (interest) VALUES
('Hiking'),
('Reading'),
('Movies'),
('Travel'),
('Sports'),
('Music'),
('Cooking'),
('Dancing'),
('Photography'),
('Gaming');

-- Create seeking table
CREATE TABLE seeking (
    seeking VARCHAR(50) PRIMARY KEY
);

-- Insert sample seeking options
INSERT INTO seeking (seeking) VALUES
('Friendship'),
('Long-term relationship'),
('Casual dating'),
('Business networking'),
('Adventure buddy');

-- Create my_contacts table
-- Profession column has UNIQUE constraint
CREATE TABLE my_contacts (
    contact_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    profession VARCHAR(50) UNIQUE NOT NULL,
    zip_code VARCHAR(4) REFERENCES zip_codes(zip_code),
    status VARCHAR(20) NOT NULL
);

-- Insert more than 15 contacts (16 here), each with unique profession, zip_code, status
INSERT INTO my_contacts (first_name, last_name, profession, zip_code, status) VALUES
('John', 'Doe', 'Doctor', '8000', 'Single'),
('Jane', 'Smith', 'Engineer', '6000', 'Divorced'),
('Alice', 'Johnson', 'Teacher', '2000', 'Single'),
('Bob', 'Brown', 'Lawyer', '4000', 'Married'),
('Charlie', 'Davis', 'Artist', '9300', 'Single'),
('David', 'Wilson', 'Programmer', '0001', 'Divorced'),
('Eve', 'Martinez', 'Nurse', '5200', 'Single'),
('Frank', 'Anderson', 'Chef', '3200', 'Widowed'),
('Grace', 'Thomas', 'Writer', '0700', 'Single'),
('Henry', 'Taylor', 'Accountant', '1200', 'Divorced'),
('Ivy', 'Moore', 'Designer', '2745', 'Single'),
('Jack', 'Jackson', 'Mechanic', '8300', 'Married'),
('Kathy', 'White', 'Scientist', '6530', 'Single'),
('Leo', 'Harris', 'Pilot', '1035', 'Divorced'),
('Mia', 'Clark', 'Actor', '0300', 'Single'),
('Noah', 'Lewis', 'Musician', '8800', 'Single');

-- Create contact_interests junction table
CREATE TABLE contact_interests (
    contact_id INT REFERENCES my_contacts(contact_id),
    interest VARCHAR(50) REFERENCES interests(interest),
    PRIMARY KEY (contact_id, interest)
);

-- Assign each contact more than 2 interests (3-4 per contact)
INSERT INTO contact_interests (contact_id, interest) VALUES
(1, 'Hiking'), (1, 'Reading'), (1, 'Movies'), (1, 'Travel'),
(2, 'Sports'), (2, 'Music'), (2, 'Cooking'),
(3, 'Dancing'), (3, 'Photography'), (3, 'Gaming'), (3, 'Hiking'),
(4, 'Reading'), (4, 'Movies'), (4, 'Travel'),
(5, 'Sports'), (5, 'Music'), (5, 'Cooking'), (5, 'Dancing'),
(6, 'Photography'), (6, 'Gaming'), (6, 'Hiking'),
(7, 'Reading'), (7, 'Movies'), (7, 'Travel'), (7, 'Sports'),
(8, 'Music'), (8, 'Cooking'), (8, 'Dancing'),
(9, 'Photography'), (9, 'Gaming'), (9, 'Hiking'), (9, 'Reading'),
(10, 'Movies'), (10, 'Travel'), (10, 'Sports'),
(11, 'Music'), (11, 'Cooking'), (11, 'Dancing'), (11, 'Photography'),
(12, 'Gaming'), (12, 'Hiking'), (12, 'Reading'),
(13, 'Movies'), (13, 'Travel'), (13, 'Sports'), (13, 'Music'),
(14, 'Cooking'), (14, 'Dancing'), (14, 'Photography'),
(15, 'Gaming'), (15, 'Hiking'), (15, 'Reading'), (15, 'Movies'),
(16, 'Travel'), (16, 'Sports'), (16, 'Music');

-- Create contact_seeking junction table
CREATE TABLE contact_seeking (
    contact_id INT REFERENCES my_contacts(contact_id),
    seeking VARCHAR(50) REFERENCES seeking(seeking),
    PRIMARY KEY (contact_id, seeking)
);

-- Assign seeking to contacts (1-3 per contact for variety)
INSERT INTO contact_seeking (contact_id, seeking) VALUES
(1, 'Friendship'), (1, 'Long-term relationship'),
(2, 'Casual dating'),
(3, 'Business networking'), (3, 'Friendship'),
(4, 'Adventure buddy'),
(5, 'Long-term relationship'), (5, 'Friendship'),
(6, 'Casual dating'), (6, 'Business networking'),
(7, 'Adventure buddy'), (7, 'Friendship'),
(8, 'Long-term relationship'),
(9, 'Casual dating'), (9, 'Friendship'),
(10, 'Business networking'),
(11, 'Adventure buddy'), (11, 'Long-term relationship'),
(12, 'Friendship'),
(13, 'Casual dating'), (13, 'Business networking'),
(14, 'Adventure buddy'),
(15, 'Long-term relationship'), (15, 'Friendship'),
(16, 'Casual dating');

-- The required LEFT JOIN query
-- Displays profession, zip_code (postal_code as zip_code, city, province), status, interests (aggregated), seeking (aggregated)
-- Uses LEFT JOIN for zip_codes (in case some contacts have no zip_code, though all do here)
-- Aggregates interests and seeking using string_agg
SELECT 
    c.profession,
    z.zip_code AS postal_code,
    z.city,
    z.province,
    c.status,
    STRING_AGG(DISTINCT i.interest, ', ' ORDER BY i.interest) AS interests,
    STRING_AGG(DISTINCT s.seeking, ', ' ORDER BY s.seeking) AS seeking
FROM 
    my_contacts c
LEFT JOIN 
    zip_codes z ON c.zip_code = z.zip_code
LEFT JOIN 
    contact_interests ci ON ci.contact_id = c.contact_id
LEFT JOIN 
    contact_interests cs ON cs.contact_id = c.contact_id  -- Wait, typo, should be contact_seeking for seeking
Wait, correction: for seeking, LEFT JOIN contact_seeking ck ON ck.contact_id = c.contact_id
LEFT JOIN seeking s ON s.seeking = ck.seeking
GROUP BY 
    c.profession, z.zip_code, z.city, z.province, c.status, c.contact_id;  -- Group by contact_id to aggregate per contact

-- Corrected query (full version)
SELECT 
    c.profession,
    z.zip_code AS postal_code,
    z.city,
    z.province,
    c.status,
    STRING_AGG(DISTINCT ci.interest, ', ' ORDER BY ci.interest) AS interests,
    STRING_AGG(DISTINCT ck.seeking, ', ' ORDER BY ck.seeking) AS seeking
FROM 
    my_contacts c
LEFT JOIN 
    zip_codes z ON c.zip_code = z.zip_code
LEFT JOIN 
    contact_interests ci ON ci.contact_id = c.contact_id
LEFT JOIN 
    contact_seeking ck ON ck.contact_id = c.contact_id
GROUP BY 
    c.contact_id, c.profession, z.zip_code, z.city, z.province, c.status
ORDER BY 
    c.profession;

-- Other project queries (examples)
-- Query all contacts
SELECT * FROM my_contacts;

-- Query interests for a specific contact
SELECT interest FROM contact_interests WHERE contact_id = 1;

-- Count contacts per province
SELECT z.province, COUNT(c.contact_id) AS num_contacts
FROM my_contacts c
JOIN zip_codes z ON c.zip_code = z.zip_code
GROUP BY z.province;