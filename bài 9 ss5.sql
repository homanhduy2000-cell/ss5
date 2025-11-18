use sakila;
-- NHIỆM VỤ 1
select film_id, title, rating, length, rental_rate
from film
where (rating= 'PG' or rating= 'G') and length>100 and rental_rate>='2.99'
order by rental_rate desc;
-- NHIỆM VỤ 2
update film 
set rental_rate = rental_rate/2
where (rating= 'PG' or rating= 'G') and length>100 and rental_rate>='2.99';
set sql_safe_updates = 0;
set sql_safe_updates = 1;
-- NHIỆM VỤ 3
/*
- RỦI RO: Nếu không có mệnh đề where ở câu lệnh update ở nhiệm vụ 2 hoặc mệnh đề where bị sai thì tất cả 
các phim sẽ được cập nhật rental_rate mới khiến cho nhiệm vụ được giao không hoàn thành, nếu không
phát hiện kịp thời sẽ làm cho các phân tích và đánh giá không chính xác dẫn đến việc thua lỗ 
và chiến dịch sẽ thất bại.
- kẾ HOẠCH HOÀN TÁC: Câu lệnh hoàn tác nếu phát hiện sai sót khi update 
update film
set retail_rate = retail_rate*2
where (rating= 'PG' or rating= 'G') and length>100 and rental_rate<'2.99';
Việc có một kế hoạch hoàn tác là một phần không thể thiếu trong quy trình quản trị dữ liệu chuyên nghiệp
vì nó giúp ngăn chặn việc lưu trữ sai dữ liệu, giảm thiểu thời gian phân tích và viết lại truy vấn sửa lỗi,
việc chuẩn bị cho thất bại là dấu hiệu chuyên nghiệp và quản trị rủi ro tốt. 
*/




