create table classes(
class_id serial primary key,
course_id int not null references courses(course_id),
instructor_id int not null references instructors(instructor_id),
semester varchar (50) not null,
year int not null,
max_students int default 30,
schedule varchar(100),
created_at timestamp default current_timestamp
);

INSERT INTO classes (
    course_id,
    instructor_id,
    semester,
    year,
    max_students,
    schedule
)
SELECT
    floor(random()*300+1)::int,
    floor(random()*500+1)::int,

    (ARRAY['Spring','Summer','Fall'])
        [floor(random()*3+1)::int],

    floor(random()*5+2023)::int,

    (ARRAY[20,25,30,40,50,60])
        [floor(random()*6+1)::int],

    'Monday - ' || floor(random()*8+9)::int || ':00'

FROM generate_series(1,1500);