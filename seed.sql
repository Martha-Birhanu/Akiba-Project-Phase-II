
BEGIN;
INSERT INTO categories(name,description)
VALUES('Programming', 'Resources about programming languages'),
    ('Database', 'Resources about database systems'),
    ('Web Development', 'Resources about building web applications'),
    ('Cybersecurity', 'Resources about information security'),
    ('Software Engineering', 'Resources about software design and testing');


INSERT INTO tags (name)
VALUES
    ('Python'),
    ('Django'),
    ('PostgreSQL'),
    ('REST API'),
    ('Authentication'),
    ('Database Design'),
    ('Testing'),
    ('Security'),
    ('Git'),
    ('Backend Development');

INSERT INTO users (username, email, password)
VALUES
    ('martha', 'martha@example.com', '!'),
    ('abebe', 'abebe@example.com', '!'),
    ('sara', 'sara@example.com', '!'),
    ('john', 'john@example.com', '!'),
    ('hana', 'hana@example.com', '!');




INSERT INTO documents (
    title,
    content,
    user_id,
    category_id
)
VALUES
    (
        'Introduction to Python',
        'Python is a high-level programming language used for web development, automation, data analysis, and scripting.',
        (SELECT id FROM users WHERE username = 'martha'),
        (SELECT id FROM categories WHERE name = 'Programming')
    ),
    (
        'Python Variables and Data Types',
        'Python supports data types such as integers, floats, strings, booleans, lists, tuples, dictionaries, and sets.',
        (SELECT id FROM users WHERE username = 'abebe'),
        (SELECT id FROM categories WHERE name = 'Programming')
    ),
    (
        'Understanding Python Functions',
        'Functions organize reusable code. They can accept parameters and return values using the return statement.',
        (SELECT id FROM users WHERE username = 'sara'),
        (SELECT id FROM categories WHERE name = 'Programming')
    ),
    (
        'Object-Oriented Programming in Python',
        'Object-oriented programming uses classes and objects to organize data and behavior. Important concepts include inheritance and encapsulation.',
        (SELECT id FROM users WHERE username = 'john'),
        (SELECT id FROM categories WHERE name = 'Programming')
    ),
    (
        'Introduction to Django',
        'Django is a Python web framework that provides tools for building database-driven web applications.',
        (SELECT id FROM users WHERE username = 'hana'),
        (SELECT id FROM categories WHERE name = 'Web Development')
    ),
    (
        'Understanding Django Models',
        'Django models define the structure of application data and provide an interface for interacting with databases through the ORM.',
        (SELECT id FROM users WHERE username = 'martha'),
        (SELECT id FROM categories WHERE name = 'Web Development')
    ),
    (
        'Django Views and URL Routing',
        'Django views process incoming requests, while URL patterns determine which view handles each request.',
        (SELECT id FROM users WHERE username = 'abebe'),
        (SELECT id FROM categories WHERE name = 'Web Development')
    ),
    (
        'Building REST APIs with Django',
        'Django REST Framework provides serializers, views, authentication, and other components for building REST APIs.',
        (SELECT id FROM users WHERE username = 'sara'),
        (SELECT id FROM categories WHERE name = 'Web Development')
    ),
    (
        'Introduction to PostgreSQL',
        'PostgreSQL is an open-source relational database management system that supports SQL, transactions, and data integrity constraints.',
        (SELECT id FROM users WHERE username = 'john'),
        (SELECT id FROM categories WHERE name = 'Database')
    ),
    (
        'SQL Primary and Foreign Keys',
        'Primary keys uniquely identify records, while foreign keys establish relationships between tables and maintain referential integrity.',
        (SELECT id FROM users WHERE username = 'hana'),
        (SELECT id FROM categories WHERE name = 'Database')
    ),
    (
        'Database Normalization Explained',
        'Database normalization organizes data to reduce unnecessary duplication. First, second, and third normal forms address different dependency problems.',
        (SELECT id FROM users WHERE username = 'martha'),
        (SELECT id FROM categories WHERE name = 'Database')
    ),
    (
        'SQL Joins and Relationships',
        'SQL joins combine related records from multiple tables. Common join types include INNER JOIN, LEFT JOIN, RIGHT JOIN, and FULL JOIN.',
        (SELECT id FROM users WHERE username = 'abebe'),
        (SELECT id FROM categories WHERE name = 'Database')
    ),
    (
        'Authentication and Authorization',
        'Authentication verifies identity, while authorization determines which resources an authenticated user can access.',
        (SELECT id FROM users WHERE username = 'sara'),
        (SELECT id FROM categories WHERE name = 'Cybersecurity')
    ),
    (
        'Introduction to Web Security',
        'Web security protects applications against vulnerabilities such as SQL injection, cross-site scripting, and cross-site request forgery.',
        (SELECT id FROM users WHERE username = 'john'),
        (SELECT id FROM categories WHERE name = 'Cybersecurity')
    ),
    (
        'Password Security Best Practices',
        'Applications should store passwords using secure password hashing algorithms and enforce appropriate authentication controls.',
        (SELECT id FROM users WHERE username = 'hana'),
        (SELECT id FROM categories WHERE name = 'Cybersecurity')
    ),
    (
        'Understanding API Security',
        'API security includes authentication, authorization, input validation, secure communication, and appropriate rate limiting.',
        (SELECT id FROM users WHERE username = 'martha'),
        (SELECT id FROM categories WHERE name = 'Cybersecurity')
    ),
    (
        'Introduction to Git',
        'Git is a distributed version control system used to track changes, manage branches, and collaborate on software projects.',
        (SELECT id FROM users WHERE username = 'abebe'),
        (SELECT id FROM categories WHERE name = 'Software Engineering')
    ),
    (
        'Software Testing Fundamentals',
        'Software testing verifies application behavior. Common approaches include unit testing, integration testing, and system testing.',
        (SELECT id FROM users WHERE username = 'sara'),
        (SELECT id FROM categories WHERE name = 'Software Engineering')
    ),
    (
        'Software Development Life Cycle',
        'The software development life cycle includes requirements analysis, design, implementation, testing, deployment, and maintenance.',
        (SELECT id FROM users WHERE username = 'john'),
        (SELECT id FROM categories WHERE name = 'Software Engineering')
    ),
    (
        'Backend Development Fundamentals',
        'Backend development involves server-side logic, database operations, API design, authentication, and application security.',
        (SELECT id FROM users WHERE username = 'hana'),
        (SELECT id FROM categories WHERE name = 'Software Engineering')
    );

INSERT INTO document_tags (document_id, tag_id)
SELECT d.id, t.id
FROM (VALUES
  ('Getting Started with Python Lists',            'python'),
  ('Understanding Python Dictionaries',            'python'),
  ('Writing Clean Functions in Python',            'python'),
  ('Writing Clean Functions in Python',            'Backend Development'),
  ('Handling Errors with Try and Except',          'python'),
  ('Handling Errors with Try and Except',          'Backend Development'),
  ('Django Project Structure Explained',           'Django'),
  ('Django Project Structure Explained',           'Backend Development'),
  ('Defining Models with the Django ORM',          'Django'),
  ('Defining Models with the Django ORM',          'Database Design'),
  ('Django Migrations Step by Step',               'Django'),
  ('Django Migrations Step by Step',               'PostgreSQL'),
  ('Building Views and URL Routes in Django',      'Django'),
  ('Building Views and URL Routes in Django',      'Backend Development'),
  ('Introduction to PostgreSQL',                   'PostgreSQL'),
  ('Introduction to PostgreSQL',                   'Database Design'),
  ('Primary Keys and Foreign Keys Explained',      'PostgreSQL'),
  ('Primary Keys and Foreign Keys Explained',      'Database Design'),
  ('Database Normalization and Third Normal Form', 'Database Design'),
  ('Writing Efficient SQL Queries with Indexes',   'PostgreSQL'),
  ('What Is a REST API?',                          'REST API'),
  ('What Is a REST API?',                          'Backend Development'),
  ('Designing RESTful Endpoints',                  'REST API'),
  ('Using HTTP Status Codes Correctly',            'REST API'),
  ('Building APIs with Django REST Framework',     'Django'),
  ('Building APIs with Django REST Framework',     'REST API'),
  ('Password Hashing and Secure Storage',          'Authentication'),
  ('Password Hashing and Secure Storage',          'Security'),
  ('Token-Based Authentication for APIs',          'Authentication'),
  ('Token-Based Authentication for APIs',          'REST API'),
  ('Token-Based Authentication for APIs',          'Security'),
  ('Unit Testing in Python with pytest',           'Testing'),
  ('Unit Testing in Python with pytest',           'python'),
  ('Version Control Workflow with Git Branches',   'Git')
) AS relationships(document_title, tag_name)
JOIN documents d
    ON d.title = relationships.document_title
JOIN tags t
    ON t.name = relationships.tag_name;


COMMIT;