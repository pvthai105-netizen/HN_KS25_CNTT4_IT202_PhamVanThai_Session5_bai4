create database others_management;
use others_management;

create table Others(
	otherId int primary key auto_increment,
    otherNote_reasons varchar(100) not null,
    created_at date default (current_date)
);

insert into Others(otherId, otherNote_reasons, created_at) values
(101,'KHACH_HUY', '2024-01-15'),
(102,'QUAN_DONG_CUA','2024-01-15'),
(103,'KHONG_CO_TAI_XE', '2024-01-15'),
(104,'BOM_HANG', '2024-01-15'),
(105,'KHACH_HUY', '2024-01-14');

-- cách dùng or
select * from Others where otherNote_reasons = 'KHACH_HUY' 
OR otherNote_reasons = 'QUAN_DONG_CUA' OR otherNote_reasons = 'KHONG_CO_TAI_XE' OR otherNote_reasons = 'BOM_HANG';

-- cách dùng in
select * from Others where otherNote_reasons in ('KHACH_HUY', 'QUAN_DONG_CUA', 'KHONG_CO_TAI_XE', 'BOM_HANG');

-- câu lẹnh tốt nhất là in vi nó ngắn gonj code nhìn sạch hơn dễ mở rộng còn hiệu năng thì ngang nhau

-- nếu mảng rỗng thì trong js e sẽ cho nó trả về mảng rôngx
--   if (!Array.isArray(otherNote_reasons) || otherNote_reasons.length === 0) {
--     return [];
--   }

