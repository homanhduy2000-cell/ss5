use sakila;
-- NHIỆM VỤ 1
insert into customer( store_id, first_name, last_name, email, address_id)
value( '2',' ANNA','HILL','ANNA.HILL@sakilacustomer.org', '5');
-- NHIỆM VỤ 2
update customer
set email = replace(email, '@sakilacustomer.org','@sakilacustomer.com')
where first_name = 'JENNIFER' and email like '%@sakilacustomer.org';
SET SQL_SAFE_UPDATES = 0;
SET SQL_SAFE_UPDATES = 1;
-- NHIỆM VỤ 3
update customer
set active= 0
where customer_id = '25';
/*
Việc đánh dấu một bản ghi là không hoạt động được ưu tiên hơn là xóa vĩnh viễn vì:
- Giúp giữ chân khách hàng khi họ muốn quay lại sử dụng dịch vụ.
- Đánh giá hiệu quả hoạt động công ty, từ đó đưa ra phương án tối ưu để giữ chân khách hàng,
giảm tối đa mức độ tài khoản không hoạt động.
*/

