SET NAMES utf8mb4;
USE skillnest;

INSERT INTO enrollments (user_id, course_id) VALUES (2, 1);
-- Expected: ERROR 1062 (23000): Duplicate entry '2-1' for key 'enrollments.uq_enrollments_user_course'
-- Explanation: a learner can enrol only once in a course; the pair (user_id, course_id) must be unique.

UPDATE enrollments SET progress = 120 WHERE id = 1;
-- Expected: ERROR 3819 (HY000): Check constraint 'chk_enrollments_progress' is violated.
-- Explanation: progress must stay between 0 and 100.

DELETE FROM courses WHERE id = 1;
-- Expected: ERROR 1451 (23000): Cannot delete or update a parent row: a foreign key constraint fails (... ON DELETE RESTRICT)
-- Explanation: enrollments keep the learners' history, so MySQL refuses to delete the course.

INSERT INTO lessons (course_id, title, position, duration_minutes) VALUES (1, 'Duplicate position', 1, 10);
-- Expected: ERROR 1062 (23000): Duplicate entry '1-1' for key 'lessons.uq_lessons_course_position'
-- Explanation: UNIQUE (course_id, position): position 1 can exist once per course.