<?php
require_once __DIR__ . '/config/database.php';

// Get selected category
$categoryId = filter_input(INPUT_GET, 'category_id', FILTER_VALIDATE_INT);

// Get all categories
$categories = $pdo->query(
    'SELECT id, nom FROM categories ORDER BY nom'
)->fetchAll();

// Get published courses
if ($categoryId) {
    $stmt = $pdo->prepare(
        'SELECT c.id, c.title, c.short_description,
                c.formateur, c.nevo,
                cat.nom AS category_name
         FROM courses c
         INNER JOIN categories cat ON c.category_id = cat.id
         WHERE c.statuss = :status
         AND c.category_id = :category_id
         ORDER BY c.published_at DESC'
    );

    $stmt->execute([
        'status' => 'published',
        'category_id' => $categoryId
    ]);
} else {
    $stmt = $pdo->prepare(
        'SELECT c.id, c.title, c.short_description,
                c.formateur, c.nevo,
                cat.nom AS category_name
         FROM courses c
         INNER JOIN categories cat ON c.category_id = cat.id
         WHERE c.statuss = :status
         ORDER BY c.published_at DESC'
    );

    $stmt->execute([
        'status' => 'published'
    ]);
}

$courses = $stmt->fetchAll();

// Escape HTML output
function e($value)
{
    return htmlspecialchars((string) $value, ENT_QUOTES, 'UTF-8');
}
?>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>SkillNest | Discover Courses</title>

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: Arial, sans-serif;
            background: #f5f7fb;
            color: #172033;
        }

        /* NAVBAR */
        .navbar {
            background: #111827;
            color: white;
            padding: 20px 8%;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .logo {
            font-size: 25px;
            font-weight: bold;
            color: #60a5fa;
        }

        .nav-links {
            display: flex;
            gap: 25px;
            list-style: none;
        }

        .nav-links a {
            color: #d1d5db;
            text-decoration: none;
            font-size: 14px;
        }

        .nav-links a:hover {
            color: white;
        }

        /* HERO */
        .hero {
            background: linear-gradient(120deg, #172554, #2563eb);
            color: white;
            padding: 75px 8%;
        }

        .hero h1 {
            font-size: 42px;
            max-width: 650px;
            margin-bottom: 18px;
        }

        .hero p {
            color: #dbeafe;
            font-size: 17px;
            max-width: 550px;
            line-height: 1.7;
        }

        .hero span {
            color: #93c5fd;
        }

        /* MAIN */
        .container {
            max-width: 1200px;
            margin: auto;
            padding: 55px 25px;
        }

        .section-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 20px;
            margin-bottom: 30px;
        }

        .section-header h2 {
            font-size: 27px;
        }

        .section-header p {
            color: #64748b;
            margin-top: 8px;
        }

        /* FILTER */
        .filter-form {
            display: flex;
            gap: 10px;
        }

        .filter-form select {
            padding: 12px 15px;
            border: 1px solid #dbe1ea;
            border-radius: 8px;
            background: white;
            font-size: 14px;
            min-width: 190px;
        }

        .filter-form button {
            padding: 12px 20px;
            border: none;
            border-radius: 8px;
            background: #2563eb;
            color: white;
            cursor: pointer;
            font-weight: bold;
        }

        .filter-form button:hover {
            background: #1d4ed8;
        }

        /* COURSE GRID */
        .course-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 25px;
        }

        .course-card {
            background: white;
            border: 1px solid #e5eaf1;
            border-radius: 14px;
            padding: 25px;
            transition: 0.25s;
        }

        .course-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 12px 30px rgba(15, 23, 42, 0.08);
        }

        .category {
            display: inline-block;
            background: #eff6ff;
            color: #2563eb;
            padding: 7px 12px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: bold;
            margin-bottom: 18px;
        }

        .course-card h3 {
            font-size: 20px;
            margin-bottom: 12px;
        }

        .course-card h3 a {
            text-decoration: none;
            color: #172033;
        }

        .course-card h3 a:hover {
            color: #2563eb;
        }

        .description {
            color: #64748b;
            font-size: 14px;
            line-height: 1.7;
            min-height: 70px;
            margin-bottom: 20px;
        }

        .course-info {
            border-top: 1px solid #edf0f5;
            padding-top: 17px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 10px;
            font-size: 13px;
            color: #64748b;
        }

        .level {
            background: #f0fdf4;
            color: #15803d;
            padding: 6px 10px;
            border-radius: 20px;
            font-weight: bold;
        }

        .course-link {
            display: block;
            text-align: center;
            background: #111827;
            color: white;
            text-decoration: none;
            padding: 12px;
            border-radius: 8px;
            margin-top: 20px;
            font-size: 14px;
            font-weight: bold;
        }

        .course-link:hover {
            background: #2563eb;
        }

        /* EMPTY STATE */
        .empty {
            background: white;
            padding: 55px 20px;
            border-radius: 14px;
            text-align: center;
            color: #64748b;
            grid-column: 1 / -1;
        }

        .empty h3 {
            color: #172033;
            margin-bottom: 10px;
        }

        /* FOOTER */
        footer {
            background: #111827;
            color: #9ca3af;
            padding: 25px;
            text-align: center;
            font-size: 13px;
        }

        /* RESPONSIVE */
        @media (max-width: 900px) {
            .course-grid {
                grid-template-columns: repeat(2, 1fr);
            }

            .section-header {
                align-items: flex-start;
                flex-direction: column;
            }
        }

        @media (max-width: 600px) {
            .navbar {
                padding: 18px 5%;
            }

            .nav-links {
                display: none;
            }

            .hero {
                padding: 55px 6%;
            }

            .hero h1 {
                font-size: 32px;
            }

            .course-grid {
                grid-template-columns: 1fr;
            }

            .filter-form {
                width: 100%;
                flex-direction: column;
            }

            .filter-form select,
            .filter-form button {
                width: 100%;
            }
        }
    </style>
</head>

<body>

    <!-- NAVBAR -->
    <header class="navbar">
        <div class="logo">SkillNest.</div>

        <ul class="nav-links">

            <li><a href="index.php">Home</a></li>
            <li><a href="#courses">Courses</a></li>

            <?php if (isset($_SESSION['user'])): ?>

                <li>
                    Welcome, <?= e($_SESSION['user']['name']) ?>
                </li>

                <?php if ($_SESSION['user']['role'] === 'admin'): ?>
                    <li><a href="admin/">Admin</a></li>
                <?php endif; ?>

                <li><a href="logout.php">Logout</a></li>

            <?php else: ?>

                <li><a href="login.php">Login</a></li>
                <li><a href="register.php">Register</a></li>

            <?php endif; ?>

        </ul>
    </header>

    <!-- HERO -->
    <section class="hero">
        <h1>Learn new skills.<br><span>Build your future.</span></h1>

        <p>
            Discover quality courses, learn from experienced instructors
            and develop the skills you need to grow.
        </p>
    </section>

    <!-- COURSES -->
    <main class="container" id="courses">

        <div class="section-header">
            <div>
                <h2>Explore Courses</h2>
                <p>Find the right course for your learning journey.</p>
            </div>

            <form method="GET" class="filter-form">

                <select name="category_id">
                    <option value="">All Categories</option>

                    <?php foreach ($categories as $cat): ?>
                        <option
                            value="<?= (int) $cat['id'] ?>"
                            <?= $categoryId === (int) $cat['id'] ? 'selected' : '' ?>>
                            <?= e($cat['nom']) ?>
                        </option>
                    <?php endforeach; ?>

                </select>

                <button type="submit">Filter Courses</button>
            </form>
        </div>

        <div class="course-grid">

            <?php if (count($courses) > 0): ?>

                <?php foreach ($courses as $course): ?>

                    <article class="course-card">

                        <span class="category">
                            <?= e($course['category_name']) ?>
                        </span>

                        <h3>
                            <a href="course.php?id=<?= (int) $course['id'] ?>">
                                <?= e($course['title']) ?>
                            </a>
                        </h3>

                        <p class="description">
                            <?= e($course['short_description']) ?>
                        </p>

                        <div class="course-info">
                            <span>
                                Instructor: <?= e($course['formateur']) ?>
                            </span>

                            <span class="level">
                                <?= e($course['nevo']) ?>
                            </span>
                        </div>

                        <a
                            class="course-link"
                            href="course.php?id=<?= (int) $course['id'] ?>">
                            View Course →
                        </a>

                    </article>

                <?php endforeach; ?>

            <?php else: ?>

                <div class="empty">
                    <h3>No courses found</h3>
                    <p>Try selecting another category.</p>
                </div>

            <?php endif; ?>

        </div>

    </main>

    <!-- FOOTER -->
    <footer>
        © <?= date('Y') ?> SkillNest. Learn something new every day.
    </footer>

</body>

</html>