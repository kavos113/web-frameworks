## クラス図

```mermaid
classDiagram
    User "1" -- "0..1" Student : students.user_id = users.id
    User "1" -- "0..1" Teacher : teachers.user_id = users.id
    User --> "1" Department : department_id
    Class --> "0..1" Department : department
    Class --> "0..*" Teacher : teachers
    Class --> "0..*" ClassPeriod : periods
    ClassPeriod --> "0..1" Room : room
    Assignment --> "0..1" ClassSchedule : class_schedule
    Assignment --> "0..*" AssignmentAttachment : attachments
    StudentAssignmentInfo --> "0..*" AssignmentAttachment : attachments
    Grades --> "0..*" StudentClassInfo : class_infos

    ClassSchedule ..> Class : class_id
    StudentClassInfo ..> Student : student_id
    StudentClassInfo ..> Class : class_id
    StudentAssignmentInfo ..> Student : student_id
    StudentAssignmentInfo ..> Assignment : assignment_id
    Grades ..> Student : student_id
    Student ..> Grade : grade
    Class ..> Semester : semesters
    ClassPeriod ..> DayOfWeek : day_of_week
    Grades ..> Semester : semester
```
