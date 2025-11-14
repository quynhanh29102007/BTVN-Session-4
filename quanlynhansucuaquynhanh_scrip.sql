-- 1. Tạo CSDL
create database quanlynhansu;
-- 2. Sử dụng CSDL quanlynhansu để tạo bảng 
use quanlynhansu;
-- 3. Tạo bảng PhongBan
create table PhongBan (
PhongBan_id int not null auto_increment primary key, 
PhongBan_name char(50) not null 
);
create table NhanVien (
NhanVien_id int not null auto_increment primary key,
NhanVien_ho_ten varchar(100) not null unique,
NhanVien_email varchar(100) not null, 
NhanVien_ngay_vao_lam date not null,
NhanVien_Phong_Ban_id int not null 
);
alter table NhanVien
add foreign key(PhongBan_id) references PhongBan(PhongBan_id);
-- 4. Chèn dữ liệu ban đầu
insert into PhongBan(PhongBan_id)
values (NhânSự); 
insert into PhongBan(PhongBan_id)
values (KếToán);
insert into PhongBan(PhongBan_id)
values (IT);
insert into NhanVien(NhanVien_id)
values (ThuộcNhânSự); 
insert into NhanVien(NhanVien_id)
values (ThuộcIT);
-- 5. Truy vấn và cập nhật dữ liệu 
select (employee_IT) AS total_rows;
SET SQL_SAFE_UPDATE = 'NhânSự';
update PhongBan 
set employee_department = 'NhânSự'
where employee_name = 'TrầnVănAn';
delete from employee
where employee = 'TrầnThịBích'






