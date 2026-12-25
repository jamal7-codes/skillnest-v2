 
SELECT * FROM courses;


 SELECT title, formateur, prix
FROM courses;


 SELECT *
FROM courses
WHERE statuss = 'published';


 SELECT *
FROM courses
WHERE prix = 0;


 SELECT *
FROM courses
WHERE nevo = 'debutant'
AND lang = 'fr';


 SELECT *
FROM courses
WHERE prix BETWEEN 100 AND 300;


 SELECT *
FROM courses
WHERE title LIKE '%JavaScript%';


 SELECT *
FROM courses
WHERE lang IN ('ar', 'en');


 SELECT *
FROM courses
ORDER BY published_at DESC;


 SELECT *
FROM courses
WHERE score IS NOT NULL
ORDER BY score DESC
LIMIT 5;


SELECT DISTINCT formateur
FROM courses;


 SELECT *
FROM courses
WHERE score IS NULL;


SELECT COUNT(*) AS total_published_courses
FROM courses
WHERE statuss = 'published';
 


SELECT ROUND(AVG(prix), 2) AS average_price
FROM courses
WHERE prix > 0;


 SELECT MAX(prix) AS highest_price
FROM courses;


 SELECT MIN(prix) AS lowest_price
FROM courses;


 SELECT SUM(registrants) AS total_enrol
FROM courses;
 
SELECT SUM(prix * registrants) AS theoretical_revenue
FROM courses;

SELECT nevo, COUNT(*) AS total_courses
FROM courses
GROUP BY nevo;


$search = %five%;
$sql = 'select * from posts where title like ?'
$stmt = $pdo-> prepare($sql);
$stmt-> execute([$search]);
$posts = $stmt->fetchAll();

foreach($posts as $post){
    echo $post-> title . <br>;
}
$sql = 'select * from posts where author = ? && is_published = ?';
$stmt = $pdo->prepare($sql);
$stmt-> execute([$author]);
$posts = $stmt->fetchAll();

foreach($posts as $post){
    echo $post->title . '<br>';
}
