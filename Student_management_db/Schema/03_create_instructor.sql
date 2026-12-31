create table instructors(
instructor_id serial primary key,
first_name varchar(50) not null,
last_name varchar(50) not null,
email varchar(100) not null,
phone varchar(20) not null,
date_of_birth date,
hire_date date default current_date,
salary decimal (10,2),
department_id int references departments(department_id),
created_at timestamp default current_timestamp
);

INSERT INTO instructors (
    first_name,
    last_name,
    email,
    phone,
    date_of_birth,
    hire_date,
    salary,
    department_id
)
SELECT
    'Instructor_' || gs,
    'Faculty_' || gs,
    'instructor' || gs || '@university.edu',
    '8' || lpad(floor(random()*1000000000)::text,9,'0'),
    DATE '1965-01-01' + floor(random()*10000)::int,
    DATE '2010-01-01' + floor(random()*6200)::int,
    round((50000 + random()*150000)::numeric,2),
    floor(random()*25+1)::int
FROM generate_series(1,500) AS gs;