create table enrollment(
enrollment_id serial primary key,
student_id int not null references students(student_id),
class_id int not null references classes(class_id) on delete cascade,
enrollment_date date default current_date,
grade varchar(2),
created_at timestamp default current_timestamp,
constraint unique_enrollment unique(student_id, class_id)
);

NSERT INTO enrollment (
    student_id,
    class_id,
    enrollment_date,
    grade
)
SELECT
    student_id,
    class_id,
    CURRENT_DATE - floor(random()*1000)::int,

    (ARRAY['A','B','C','D','F'])
        [floor(random()*5+1)::int]

FROM (
    SELECT DISTINCT
        floor(random()*10000+1)::int AS student_id,
        floor(random()*1500+1)::int AS class_id
    FROM generate_series(1,50000)
) AS generated;