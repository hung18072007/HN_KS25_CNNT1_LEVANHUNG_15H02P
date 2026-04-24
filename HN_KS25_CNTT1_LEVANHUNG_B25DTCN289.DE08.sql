create database hackathon;
use hackathon;
set sql_safe_updates = 0;
-- phần 1 : Tạo bảng 
create table guests (
	guest_id varchar(5) primary key,
    full_name varchar(100) not null,
    email varchar(100) unique NOT NULL,
    phone varchar(15) unique NOT NULL
);
create table RoomTypes (
	type_id varchar(5) primary key,
    type_name varchar(100) unique NOT NULL
);

create table rooms (
	room_id varchar(5) primary key,
    room_name varchar(100) unique NOT NULL,
    type_id varchar(5) NOT NULL,
    foreign key (type_id) references RoomTypes(type_id),
    price_per_night decimal(10,2),
    capacity int NOT NULL
);
create table reservations(
	reservation_id int primary key auto_increment,
    guest_id varchar(5) not null,
    foreign key (guest_id) references guests(guest_id),
    room_id varchar(5) not null,
    foreign key (room_id) references rooms(room_id),
    status varchar(20) not null ,
    check_in_date date not null
);
-- 2. THÊM DỮ LIỆU 
insert into guests(guest_id,full_name,email,phone)
values
('G01','LÊ VĂN TÁM','tam.lv@gmail.com',0901111111),
('G02','Bùi Thị Lan','lan.bt@gmail.com',0902222222),
('G03','Đỗ Hữu Trọng','trong.dh@gmail.com',0903333333),
('G04','Lý Thanh Hà','ha.lt@gmail.com',0904444444),
('G05','Trương Vĩnh Ký','ky.tv@gmail.com',0905555555);

insert into RoomTypes (type_id,type_name)
values 
('T01','Standard'),
('T02','Superior'),
('T03','Deluxe'),
('T04','Suite');

insert into Rooms(room_id,room_name,type_id,price_per_night,capacity)
values
('R01','Phòng 101','T01',500000,2),
('R02','Phòng 102','T01',500000,2),
('R03','Phòng 201','T02',800000,2),
('R04','Phòng 301','T03',1200000,3),
('R05','Phòng 401','T04',2500000,4);

insert into reservations(reservation_id,guest_id,room_id,status,check_in_date)
values
(1,'G01','R01','Booked','2025-10-01'),
(2,'G02','R03','Checked_in','2025-10-02'),
(3,'G03','R02','Checked_in','2025-10-03'),
(4,'G04','R05','Cancelled','2025-10-04'),
(5,'G05','R01','Booked','2025-10-05');

-- 3. Phòng 401' vừa được nâng cấp, hãy tăng capacity thêm 2 người và tăng price_per_night lên 5%.
update rooms
set capacity = capacity + 2, price_per_night =price_per_night *1.05;

-- 4.Cập nhật số điện thoại của khách hàng có guest_id = 'G03' thành '0999999999'.
update guests
set phone = 0999999999
where guest_id = 'G03';

-- 5.Xóa tất cả các bản ghi đặt phòng trong bảng Reservations có trạng thái là 'Cancelled' và có ngày check-in trước ngày '2025-10-03'.
delete from reservations
where status = 'cancelled' and check_in_date < '2025-10-03';
select * from reservations;

-- 6. Liệt kê các phòng gồm room_id, room_name, price_per_night có giá mỗi đêm từ 800,000 đến 2,000,000 và có sức chứa (capacity) > 2. 
select room_id ,room_name , price_per_night from rooms
where price_per_night between 800000 and 2000000 and capacity >2;

-- 7.Lấy thông tin full_name, email của những khách hàng có họ là 'Lê'.
select full_name , email from guests
where full_name like '%Lê%';

-- 8. Hiển thị danh sách các lượt đặt phòng gồm reservation_id, guest_id, check_in_date. Sắp xếp theo check_in_date giảm dần.
select reservation_id , guest_id ,check_in_date from reservations
order by check_in_date desc;

-- 9 . Lấy ra 3 phòng có giá (price_per_night) đắt nhất trong khách sạn.
select * from rooms
order by price_per_night desc
limit 3;
-- 10.Hiển thị danh sách room_name, capacity từ bảng Rooms, bỏ qua 2 phòng đầu tiên và lấy 2 phòng tiếp theo (Phân trang). 
select room_name , capacity from rooms
limit 2 offset 2;

-- 11. Hiển thị danh sách gồm: reservation_id, full_name (của khách), room_name (của phòng) và check_in_date. Chỉ lấy những đơn đặt có trạng thái 'Booked'.
select r.reservation_id , g.full_name
from reservations as r
inner join guests as g
on r.guest_id = g.guest_id;

-- 12. Liệt kê tất cả các Loại phòng (RoomType) và tên phòng (room_name) thuộc loại đó. Hiển thị cả những loại phòng chưa có phòng nào.
select ro.type_id , ro.type_name , r.room_name
from RoomTypes as ro
left join rooms as r
on ro.type_id = r.type_id ;


-- 13. Tính tổng số lượt đặt phòng theo từng trạng thái (status). Kết quả gồm hai cột: status và Total_Reservations. 
select r.status, count(r.reservation_id) as count_room_book
from reservations as r
group by r.status;

-- 14. Thống kê số lượng phòng mà mỗi khách hàng đã đặt. Chỉ hiển thị tên khách hàng (full_name) có từ 2 lượt đặt trở lên.
SELECT 
    g.full_name, 
    COUNT(re.reservation_id) AS total_reservations
FROM reservations as re
inner JOIN guests as g
ON re.guest_id = g.guest_id
GROUP BY g.guest_id
HAVING COUNT(re.reservation_id) >= 2;


-- 15. Lấy thông tin chi tiết các phòng (room_id, room_name, price_per_night) có giá mỗi đêm nhỏ hơn giá trung bình của tất cả các phòng trong khách sạn.
select room_id , room_name , price_per_night from rooms
where price_per_night < (select avg(price_per_night) from rooms);


 