/*
- Thiếu alias để đặt tên cho bảng ảo
- Derived Table (bảng dẫn xuất) là một bảng tạm thời được tạo ra từ một câu lệnh SELECT con (subquery) 
và được đặt trong mệnh đề FROM, rồi dùng như một bảng bình thường.
- Vì sao SQL yêu cầu “gắt” ở FROM (phải có alias, cấu trúc rõ ràng):
+ Mọi bảng trong FROM phải có tên → để truy cập cột (nên derived table bắt buộc phải có alias).
+ Đảm bảo tính rõ ràng & tránh mơ hồ khi truy vấn phức tạp.
+ Giúp bộ tối ưu (query optimizer) hiểu và xử lý truy vấn tốt hơn.
*/
drop database if exists b2s7;
create database b2s7;
use b2s7;

create table students(
id int primary key auto_increment,
name varchar(50) not null
);

create table payments(
amount decimal(18,2) not null,
id int primary key auto_increment,
student_id int,
foreign key(student_id) references students (id)
);

insert into students (name) values 
('Nguyen A'), ('Tran B'), ('Le C'), ('Pham D'), ('Hoang E'),
('Do F'), ('Vu G'), ('Bui H'), ('Dang I'), ('Nguyen K');

insert into payments (student_id, amount) values
(1, 12000000), 
(2, 6000000), 
(2, 5000000),
(3, 5000000),
(5, 15000000),
(6, 2000000), 
(6, 2000000),
(7, 11000000),
(8, 9000000),
(9, 3000000), 
(9, 3000000),
(10, 10000000);

select sum(total_spent) as total_cash
from(
select student_id,sum(amount) as total_spent
from payments
group by student_id
having sum(amount) > 10000000
)as spent_table;