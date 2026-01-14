create table OrderInfo (
	id serial primary key,
	customer_id int,
	order_date date,
	total numeric(10,2),
	status varchar(20)
);

-- Thêm 5 đơn hàng mẫu với tổng tiền khác nhau
insert into OrderInfo (customer_id, order_date, total, status) values
(100, '2024-10-01', 500000, 'Completed'),
(101, '2024-10-20', 300000, 'Completed'),
(102, '2024-10-14', 200000, 'Processing'),
(103, '2024-11-07', 700000, 'Processing'),
(104, '2024-09-23', 600000, 'Completed');

-- Truy vấn các đơn hàng có tổng tiền lớn hơn 500,000
select * from OrderInfo where total > 500000;

-- Truy vấn các đơn hàng có ngày đặt trong tháng 10 năm 2024
select * from OrderInfo where order_date between '2024-10-01' and '2024-10-31';

-- Liệt kê các đơn hàng có trạng thái khác "completed"
select * from OrderInfo where status <> 'Completed';

-- Lấy 2 đơn hàng mới nhất
select * from OrderInfo order by order_date DESC limit 2;