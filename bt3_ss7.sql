use ss7;
create table Students(
id_students int auto_increment primary key,
name_students varchar(50),
email_student varchar(50)
);
CREATE TABLE Payments (
    id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    amount DECIMAL(12,2),
    payment_date DATE,
    FOREIGN KEY (student_id) REFERENCES Students(id)
);
SELECT s.email
FROM Students s
WHERE NOT EXISTS (
    SELECT *
    FROM Payments p
    WHERE p.student_id = s.id
      AND YEAR(p.payment_date) = 2024
);
/*
EXISTS dùng cơ chế short-circuit: chỉ cần tìm thấy 1 dòng match là dừng ngay, không quét tiếp.
Với mỗi student, DB chỉ cần lookup nhanh trong index của Payments rồi thoát sớm → đọc ít dữ liệu hơn rất nhiều.
NOT IN phải build cả tập lớn + dễ lỗi NULL → tốn tài nguyên ⇒ NOT EXISTS nhanh và ổn định hơn ở scale lớn.
*/