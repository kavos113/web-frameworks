-----------------------------------
------        users         -------
-----------------------------------

-- name: GetUserById :one
SELECT * FROM users
WHERE id = ?;

-- name: GetUserByEmail :one
SELECT * FROM users
WHERE email = ?;

-- name: SearchUsersByDepartment :many
SELECT * FROM users
WHERE department_id = ? LIMIT ? OFFSET ?;

-- name: CreateUser :execresult
INSERT INTO users (
    id, name, email, enrollment_date, password, department_id
) VALUES (
    ?, ?, ?, ?, ?, ?   
);

-- name: UpdateUser :execresult
UPDATE users
SET name = ?, email = ?, enrollment_date = ?, password = ?, department_id = ?
WHERE id = ?;

-- name: DeleteUser :exec
DELETE FROM users
WHERE id = ?;

------------------------------------
------      departments      -------
------------------------------------

-- name: GetDepartmentById :one
SELECT * FROM departments
WHERE id = ?;

-- name: CreateDepartment :execresult
INSERT INTO departments (
    id, name
) VALUES (
    ?, ?
);

------------------------------------
------      students         -------
------------------------------------

-- name: GetStudentById :one
SELECT * FROM students
WHERE user_id = ?;

-- name: GetUserWithStudentInfoById :one
SELECT u.*, s.grade_level, s.student_number
FROM users u
JOIN students s ON u.id = s.user_id
WHERE u.id = ?;

-- name: SearchStudentsByGradeLevel :many
SELECT u.*, s.grade_level, s.student_number
FROM users u
JOIN students s ON u.id = s.user_id
WHERE s.grade_level = ? LIMIT ? OFFSET ?;

-- name: SearchStudentsByDepartment :many
SELECT u.*, s.grade_level, s.student_number
FROM users u
JOIN students s ON u.id = s.user_id
WHERE u.department_id = ? LIMIT ? OFFSET ?;

-- name: CreateStudent :execresult
INSERT INTO students (
    user_id, grade_level, student_number
) VALUES (
    ?, ?, ?
);

-- name: UpdateStudent :execresult
UPDATE students
SET grade_level = ?, student_number = ?
WHERE user_id = ?;

-----------------------------------
------      teachers        -------
-----------------------------------

-- name: GetTeacherById :one
SELECT * FROM teachers
WHERE user_id = ?;

-- name: GetUserWithTeacherInfoById :one
SELECT u.*, t.user_id
FROM users u
JOIN teachers t ON u.id = t.user_id
WHERE u.id = ?;

-- name: SearchTeachersByDepartment :many
SELECT u.*, t.user_id
FROM users u
JOIN teachers t ON u.id = t.user_id
WHERE u.department_id = ? LIMIT ? OFFSET ?;

-- name: CreateTeacher :execresult
INSERT INTO teachers (
    user_id
) VALUES (
    ?
);

-----------------------------------
------      rooms           -------
-----------------------------------

-- name: GetRoomById :one
SELECT * FROM rooms
WHERE id = ?;

-- name: ListRoomsByBuilding :many
SELECT * FROM rooms
WHERE building = ?;

-- name: CreateRoom :execresult
INSERT INTO rooms (
    id, building, room_number
) VALUES (
    ?, ?, ?
);

-- name: UpdateRoom :execresult
UPDATE rooms
SET building = ?, room_number = ?
WHERE id = ?;

-- name: DeleteRoom :exec
DELETE FROM rooms
WHERE id = ?;