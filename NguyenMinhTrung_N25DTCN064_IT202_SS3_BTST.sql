-- Thiết kế luồng xử lý "Bẫy dữ liệu" (Edge Cases): Hệ thống của bạn sẽ dùng lệnh DML nào và xử lý ra sao nếu:
-- -Khách hàng cố tình nhập số lượng (Quantity) là một số âm (ví dụ: -5)?
-- Nếu khách hàng cố tình nhập số lượng âm thì em sẽ dùng Lệnh DML là delete để xóa đơn hàng đó đồng thời báo lỗi (Việc của backend developer)
-- -Khách hàng bấm "Add to cart" đúng mặt hàng đã có sẵn trong giỏ? (Gợi ý: Update số lượng hay Insert dòng mới?).
-- Nếu khách hàng bấm Add to cart đúng mặt hàng đang có sẵn trong giỏi hàng thì em sẽ dùng lệnh DML là update để tăng số lượng sản phẩm trong
-- giỏ hàng lên thay vì viết ra một dòng trùng lặp

-- Sản phẩm hoàn chỉnh (Source Code DML): Viết 4 câu lệnh SQL (INSERT, SELECT, UPDATE, DELETE) phục vụ cho 4 tính năng trên. Đảm bảo các câu 
-- lệnh cập nhật hoặc xóa phải có chốt chặn WHERE để người này không can thiệp vào giỏ hàng của người khác.

create database carts_db;
use carts_db;

create table cart_items (
	cart_item_id int primary key auto_increment,
    user_id int,
    product_id int,
    quantity int,
    added_date datetime default current_timestamp
);

insert into cart_items (cart_item_id, user_id, product_id, quantity, added_date) values (2, 1, 1, 20, '2026-01-02 21:40:21');

select * from cart_items;

update cart_items 
set quantity = 50
where cart_item_id = 1;

delete from cart_items 
where cart_item_id = 2;