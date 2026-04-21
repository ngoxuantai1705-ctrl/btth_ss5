


create database orders;
use orders;

create table orders (
    order_id bigint auto_increment primary key,
    user_id bigint null comment 'khoa ngoai lien ket bang users, cho phep null voi don ao',
    total_amount decimal(15, 2) not null comment 'tong gia tri don hang',
    status varchar(50) not null default 'pending' comment 'trang thai: pending, success, cancelled',
    note text null comment 'ghi chu: giao gap, hang de vo',
    created_at timestamp default current_timestamp comment 'thoi gian tao',
    updated_at timestamp default current_timestamp on update current_timestamp comment 'thoi gian cap nhat'
) engine=innodb default charset=utf8mb4 collate=utf8mb4_unicode_ci;

-- trong sql, and co do uu tien cao hon or

-- loi thuong gap:
-- neu viet:
-- where total_amount ... and status ... and note like '%gap%' or user_id is null
-- sql se hieu la:
-- (dieu kien 1 and dieu kien 2 and note gap) or (user_id is null)
-- hau qua:
-- tat ca don ao (user_id is null) se bi lot luoi
-- khong can biet co nam trong khoang tien hay trang thai hay khong

-- ky thuat khoa bay:
-- dung dau ngoac () de gom cum or thanh 1 khoi logic
-- sau do moi ket hop voi cac dieu kien bat buoc


select 
    order_id,
    user_id,
    total_amount,
    status,
    note,
    case
        when total_amount > 4000000 then 'nguy hiem'
        else 'binh thuong'
    end as alert_level
from orders
where total_amount between 2000000 and 5000000
and status <> 'cancelled'
and (note like '%gap%' or user_id is null)
order by total_amount desc
limit 20 offset 40;