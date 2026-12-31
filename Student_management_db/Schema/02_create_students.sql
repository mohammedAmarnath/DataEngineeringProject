create table students(
student_id serial primary key,
first_name varchar(50) not null,
last_name varchar(50) not null,
email varchar(100) not null,
phone varchar(20) not null,
date_of_birth date,
enrollment_date date default current_date,
department_id int references departments(department_id),
is_active boolean default true,
created_at timestamp default current_timestamp
);

INSERT INTO students (
    first_name,
    last_name,
    email,
    phone,
    date_of_birth,
    enrollment_date,
    department_id,
    is_active
)
SELECT
    (ARRAY[
        'Aarav','Rahul','Arjun','Kabir','Rohan',
        'Aisha','Sara','Priya','Zoya','Diya',
        'Aditya','Sameer','Ishaan','Meera','Anaya'
    ])[floor(random()*15+1)::int],

    (ARRAY[
        'Sharma','Patel','Khan','Singh','Mehta',
        'Iyer','Reddy','Nair','Gupta','Shaikh'
    ])[floor(random()*10+1)::int],

    'student' || gs || '@university.edu',

    '9' || lpad(floor(random()*1000000000)::text,9,'0'),

    DATE '1999-01-01' + floor(random()*3650)::int,

    DATE '2021-01-01' + floor(random()*2190)::int,

    floor(random()*25+1)::int,

    random() > 0.10

FROM generate_series(1,10000) AS gs;