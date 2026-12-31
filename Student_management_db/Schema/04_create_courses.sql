create table courses(
course_id serial primary key,
course_code VARCHAR(20) not null unique,
name VARCHAR(50) not null,
description text,
credits int,
department_id int references departments(department_id),
created_at timestamp default current_timestamp
);

INSERT INTO courses (
    course_code,
    name,
    description,
    credits,
    department_id
)
SELECT
    'CRS' || LPAD(
        ROW_NUMBER() OVER (
            ORDER BY department_id, course_order
        )::TEXT, 3, '0'
    ),
    course_name,
    'Academic study of ' || course_name ||
    ' with theoretical and practical applications.',
    CASE
        WHEN course_order <= 3 THEN 4
        WHEN course_order <= 8 THEN 3
        ELSE 2
    END,
    department_id
FROM (
    SELECT
        department_id,
        course_name,
        course_order
    FROM (
        VALUES
        (1, ARRAY[
            'Introduction to Programming','Data Structures',
            'Algorithms','Object Oriented Programming',
            'Database Management Systems','Operating Systems',
            'Computer Networks','Software Engineering',
            'Compiler Design','Cloud Computing',
            'Artificial Intelligence','Distributed Systems'
        ]),
        (2, ARRAY[
            'Web Development','Java Programming',
            'Python Programming','Network Administration',
            'Information Systems','System Analysis',
            'Mobile Application Development','Web Technologies',
            'IT Infrastructure','Cybersecurity',
            'Software Testing','Enterprise Applications'
        ]),
        (3, ARRAY[
            'Introduction to Data Science','Machine Learning',
            'Deep Learning','Data Mining',
            'Data Visualisation','Big Data Analytics',
            'Statistical Learning','Data Engineering',
            'Natural Language Processing','Data Warehousing',
            'Predictive Analytics','Business Intelligence'
        ]),
        (4, ARRAY[
            'Calculus I','Calculus II','Linear Algebra',
            'Differential Equations','Discrete Mathematics',
            'Numerical Methods','Abstract Algebra','Real Analysis',
            'Complex Analysis','Mathematical Modelling',
            'Operations Research','Vector Calculus'
        ]),
        (5, ARRAY[
            'Classical Mechanics','Quantum Mechanics',
            'Electromagnetism','Thermodynamics','Optics',
            'Modern Physics','Nuclear Physics','Astrophysics',
            'Electronics Physics','Statistical Mechanics',
            'Atomic Physics','Solid State Physics'
        ]),
        (6, ARRAY[
            'General Chemistry','Organic Chemistry',
            'Inorganic Chemistry','Physical Chemistry',
            'Analytical Chemistry','Biochemistry',
            'Environmental Chemistry','Chemical Kinetics',
            'Spectroscopy','Polymer Chemistry',
            'Industrial Chemistry','Medicinal Chemistry'
        ]),
        (7, ARRAY[
            'Cell Biology','Genetics','Molecular Biology',
            'Microbiology','Biotechnology Fundamentals',
            'Immunology','Bioprocess Engineering','Bioinformatics',
            'Genetic Engineering','Plant Biotechnology',
            'Animal Biotechnology','Industrial Biotechnology'
        ]),
        (8, ARRAY[
            'Engineering Mechanics','Thermodynamics',
            'Fluid Mechanics','Machine Design',
            'Manufacturing Technology','Heat Transfer',
            'Automobile Engineering','CAD and CAM',
            'Strength of Materials','Robotics',
            'Industrial Engineering','Mechatronics'
        ]),
        (9, ARRAY[
            'Structural Engineering','Surveying',
            'Geotechnical Engineering','Transportation Engineering',
            'Environmental Engineering','Concrete Technology',
            'Hydraulics','Construction Management',
            'Water Resources Engineering','Building Materials',
            'Structural Analysis','Foundation Engineering'
        ]),
        (10, ARRAY[
            'Circuit Theory','Electrical Machines','Power Systems',
            'Control Systems','Power Electronics',
            'Electrical Measurements','Digital Electronics',
            'Electric Drives','Renewable Energy Systems',
            'High Voltage Engineering','Electrical Design',
            'Signals and Systems'
        ]),
        (11, ARRAY[
            'Digital Logic Design','Microprocessors',
            'Embedded Systems','Analog Electronics',
            'Digital Signal Processing','VLSI Design',
            'Communication Systems','Microcontrollers',
            'Electronic Devices','Wireless Communication',
            'Control Electronics','Antenna Engineering'
        ]),
        (12, ARRAY[
            'Principles of Management','Marketing Management',
            'Organisational Behaviour','Human Resource Management',
            'Operations Management','Business Strategy',
            'Entrepreneurship','Business Communication',
            'Project Management','International Business',
            'Supply Chain Management','Business Ethics'
        ]),
        (13, ARRAY[
            'Microeconomics','Macroeconomics',
            'Development Economics','International Economics',
            'Econometrics','Public Economics','Labour Economics',
            'Monetary Economics','Environmental Economics',
            'Game Theory','Indian Economy','Economic Policy'
        ]),
        (14, ARRAY[
            'Financial Accounting','Cost Accounting',
            'Corporate Accounting','Auditing','Taxation',
            'Management Accounting','Financial Reporting',
            'Accounting Information Systems','Advanced Accounting',
            'Business Law','International Accounting',
            'Forensic Accounting'
        ]),
        (15, ARRAY[
            'Principles of Finance','Corporate Finance',
            'Investment Analysis','Financial Markets',
            'Portfolio Management','Risk Management',
            'Banking and Financial Services','Derivatives',
            'Financial Modelling','International Finance',
            'Financial Planning','Security Analysis'
        ]),
        (16, ARRAY[
            'Introduction to Psychology','Social Psychology',
            'Cognitive Psychology','Developmental Psychology',
            'Abnormal Psychology','Clinical Psychology',
            'Organisational Psychology','Research Methods',
            'Personality Psychology','Educational Psychology',
            'Behavioural Psychology','Psychological Assessment'
        ]),
        (17, ARRAY[
            'English Composition','Academic Writing',
            'English Literature','Creative Writing',
            'British Literature','American Literature',
            'Communication Skills','Literary Criticism',
            'Technical Writing','Modern Poetry',
            'Drama and Theatre','Linguistics'
        ]),
        (18, ARRAY[
            'World History','Ancient Civilisations',
            'Modern History','Medieval History','Indian History',
            'Political History','History of Europe','Historical Research',
            'Cultural History','Economic History',
            'Contemporary History','Historical Geography'
        ]),
        (19, ARRAY[
            'Probability Theory','Applied Statistics',
            'Regression Analysis','Time Series Analysis',
            'Statistical Inference','Sampling Theory',
            'Experimental Design','Bayesian Statistics',
            'Multivariate Analysis','Statistical Computing',
            'Survey Methodology','Biostatistics'
        ]),
        (20, ARRAY[
            'Environmental Studies','Ecology','Climate Change',
            'Environmental Management','Biodiversity Conservation',
            'Pollution Control','Natural Resource Management',
            'Environmental Policy','Sustainable Development',
            'Environmental Impact Assessment','Waste Management',
            'Renewable Energy'
        ]),
        (21, ARRAY[
            'Introduction to AI','Machine Learning',
            'Neural Networks','Computer Vision',
            'Natural Language Processing','Robotics',
            'Expert Systems','AI Ethics','Reinforcement Learning',
            'Generative AI','Intelligent Systems',
            'Deep Learning Applications'
        ]),
        (22, ARRAY[
            'Introduction to Cybersecurity','Ethical Hacking',
            'Network Security','Cryptography','Digital Forensics',
            'Information Security','Penetration Testing',
            'Security Operations','Application Security',
            'Cloud Security','Incident Response','Malware Analysis'
        ]),
        (23, ARRAY[
            'Constitutional Law','Criminal Law','Contract Law',
            'Corporate Law','International Law','Civil Procedure',
            'Property Law','Administrative Law','Human Rights Law',
            'Environmental Law','Intellectual Property Law',
            'Legal Research'
        ]),
        (24, ARRAY[
            'Human Anatomy','Human Physiology','Epidemiology',
            'Public Health','Health Policy','Community Medicine',
            'Health Administration','Nutrition Science',
            'Biostatistics','Disease Prevention','Environmental Health',
            'Healthcare Management'
        ]),
        (25, ARRAY[
            'Media Studies','Mass Communication','Journalism',
            'Digital Media','Public Relations','Advertising',
            'Film Studies','Broadcast Journalism','Media Ethics',
            'Visual Communication','Content Production',
            'Social Media Management'
        ])
    ) AS catalog(department_id, course_names)
    CROSS JOIN LATERAL
        UNNEST(course_names)
        WITH ORDINALITY AS u(course_name, course_order)
) AS expanded;