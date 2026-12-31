create table departments(
department_id serial primary key,
name VARCHAR(100) unique not null,
building VARCHAR(100),
created_at TIMESTAMP default current_timestamp 
);

INSERT INTO departments (name, building)
SELECT
    'Department of ' || dept,
    'Building ' || ((id % 6) + 1)
FROM (
    SELECT
        id,
        (ARRAY[
            'Computer Science',
            'Information Technology',
            'Data Science',
            'Mathematics',
            'Physics',
            'Chemistry',
            'Biotechnology',
            'Mechanical Engineering',
            'Civil Engineering',
            'Electrical Engineering',
            'Electronics',
            'Business Administration',
            'Economics',
            'Accounting',
            'Finance',
            'Psychology',
            'English',
            'History',
            'Statistics',
            'Environmental Science',
            'Artificial Intelligence',
            'Cybersecurity',
            'Law',
            'Public Health',
            'Media Studies'
        ])[id] AS dept
    FROM generate_series(1,25) AS id
) d;