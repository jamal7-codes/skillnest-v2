INSERT INTO courses(
    title,
    short_description,
    formateur,
    nevo,
    lang,
    duration_hours,
    statuss,
    registrants,
    score,
    prix,
    published_at,
    category_id
)

values ('Git & GitHub Workflows',
    'Version control for developers',
    'Ahmed Benali',
    'debutant',
    'en',
    14,
    'draft',
    0,
    NULL,
    90,
    NULL,
    1
);


/* 
DELETE FROM categories WHERE id = 1;

SELECT * FROM categories;

SELECT * FROM courses;

SELECT * FROM courses
WHERE id = 1;

SELECT * FROM courses
WHERE prix = 0;

SELECT * FROM courses
WHERE statuss = 'draft';

SELECT * FROM courses
WHERE category_id = 1;

SELECT COUNT(*) FROM courses;

SELECT DISTINCT lang FROM courses;

SELECT * FROM courses
ORDER BY prix ASC;

SELECT * FROM courses
LIMIT 5;

UPDATE courses SET regisrants = registrants + 1 WHERE id = 1;


*/



