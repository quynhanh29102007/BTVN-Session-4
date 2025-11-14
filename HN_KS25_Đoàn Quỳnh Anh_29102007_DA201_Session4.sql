-- 1. THÊM DỮ LIỆU VÀO BẢNG VỚI CÁC THÔNG TIN
insert into employee(employee_firstname,employee_lastname)
values('Nguyễn','Văn A');
-- 2. THÊM DỮ LIỆU VÀO BẢNG VỚI CÁC THÔNG TIN
insert into hirdedate(hiredate_recruit)
values('2025-10-29');
/*
-- 3. CẬP NHẬT DỮ LIỆU BẢNG: Update
UPDATE (table_name)
SET Column 1 = value1, 
  ....,
columnN = valueN
WHERE condition;
Lưu ý: Nếu không sử dụng where thì sẽ cập nhật tất cả dữ liệu  
--> nguy hiểm --> chặn bởi cơ chế safe-mode của MySQL 
*/
-- 1. Cập nhật bảng lương của nhân viên thành 4800
SET SQL_SAFE_UPDATE = 4800;
update salary 
set employee_salary = '4800'
where employee_id = 2;
-- 2. Cập nhật hiredate của nhân viên có tên David
SET SQL_SAFE_UPDATE = 2021-08-01;
update hiredate 
set hiredate = '2021-08-01'
where employee_firstname = 'David';
-- 3. Xóa nhân viên có Employee=1
delete from employee
where employee_id = '1' ;
delete from employee_salary
where employee_salary<5000;
-- 4. Truy vấn dữ liệu 
select employee
where employee_salary<5000
order by hiredate(giảm dần);
-- 5. Thống kê nhân viên theo bộ phận
select count(employee_quantity) AS total_rows
from employee;
select count(department_name) AS total_rows
from employee;
-- 6. Hiển thị lương trung bình của bộ phận
select avg(salary) AS average_salary
from salary
group by employee_id
having avg(salary)>5000;

