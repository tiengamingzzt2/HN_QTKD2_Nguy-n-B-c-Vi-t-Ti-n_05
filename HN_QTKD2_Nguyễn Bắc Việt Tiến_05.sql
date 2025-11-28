-- Phần I : THIẾT KẾ VÀ KHỞI TẠO CSDL

/*
Câu 1. Tạo CSDL và các bảng
*/
create database ClinicDB;

use ClinicDB ; 

create table Patients (
	patient_id int primary key auto_increment,
    patient_name varchar(100) not null,
    age int ,
    gender varchar(10) ,
    phone varchar(15)
);


create table Doctors(
	doctor_id int primary key auto_increment,
    doctor_name varchar(100) not null,
    specialization varchar(50) ,
    salary decimal(10,2)
);


create table Appointments (
	appointment_id int primary key auto_increment,
    patient_id int ,
    foreign key (patient_id) references Patients(patient_id),
    doctor_id int ,
    foreign key (doctor_id) references Doctors(doctor_id),
    appointment_date datetime,
    diagnosis varchar(255)
);


/*
Câu 2: Thêm dữ liệu
*/

insert into Patients (patient_name,age,gender,phone)
values
	('Nguyen Van An', 25, 'Nam', '0901111111'),
	('Tran Thi Binh', 30, 'Nu', '0902222222'),
	('Le Van Cuong', 45, 'Nam', '0903333333'),
	('Pham Thi Dung', 28, 'Nu', '0904444444'),
	('Hoang Van Em', 60, 'Nam', '0905555555'),
	('Do Thi Hoa', 55, 'Nu', '0906666666'),
	('Vu Van Giang', 18, 'Nam', '0907777777'),
	('Bui Thi Hang', 22, 'Nu', '0908888888'),
	('Ngo Van Hung', 35, 'Nam', '0909999999'),
	('Trinh Thi Khoi', 40, 'Nu', '0910000000');


insert into Doctors (doctor_name,specialization,salary)
values
	('Dr. Le Minh', 'Noi khoa', 20000000),
	('Dr. Pham Huong', 'Nhi khoa', 18000000),
	('Dr. Tran Duc', 'Ngoai khoa', 25000000),
	('Dr. Nguyen Lan', 'Da lieu', 15000000),
	('Dr. Hoang Tuan', 'Tim mach', 30000000),
	('Dr. Vu Mai', 'Than kinh', 28000000),
	('Dr. Do Hung', 'Noi khoa', 19000000),
	('Dr. Bui Thao', 'Nhi khoa', 17000000),
	('Dr. Ngo Kien', 'Rang Ham Mat', 22000000),
	('Dr. Trinh Ly', 'Mat', 16000000);


insert into Appointments (patient_id,doctor_id,appointment_date,diagnosis)
values
	(1, 1, '2024-01-10 08:30:00', 'Dau da day'),
	(2, 2, '2024-01-11 09:00:00', 'Sot virus'),
	(3, 3, '2024-01-12 10:15:00', 'Gay xuong tay'),
	(4, 4, '2024-01-13 14:00:00', 'Di ung da'),
	(5, 5, '2024-01-14 15:30:00', 'Tang huyet ap'),
	(6, 6, '2024-01-15 08:00:00', 'Dau dau man tinh'),
	(7, 7, '2024-01-16 11:00:00', 'Viem hong'),
	(8, 8, '2024-01-17 13:45:00', 'Ho khan'),
	(9, 9, '2024-01-18 16:00:00', 'Sau rang'),
	(10, 10, '2023-12-20 09:30:00', 'Can thi');
    
    
    
-- PHẦN 2: THAO TÁC DỮ LIỆU (DML)

/*
Câu 3: Cập nhật dữ liệu 

	1.Cập nhật chuyên khoa (specialization) của bác sĩ có tên "Dr. Le Minh" thành "Noi tiet".
*/

SET SQL_SAFE_UPDATES = 0;

update doctors
set specialization = 'Noi tiet'
where doctor_name like 'Dr. Le Minh';

/*
Cập nhật chẩn đoán (diagnosis) trong bảng Appointments của bệnh nhân có patient_id = 1 thành "Viem loet da day".
*/

update appointments
set diagnosis = 'Viem loet da day'
where patient_id = 1;


/*
Câu 4: Cập nhật dữ liệu

 1.Xóa các lịch khám trong bảng Appointments có năm khám (appointment_date) là 2023.
*/

delete from appointments 
where appointment_date like '2023-%%-%% %%:%%:%%';


/*
2.Xóa bác sĩ có tên "Dr. Trinh Ly" khỏi bảng Doctors
*/

delete from doctors
where doctor_name like 'Dr. Trinh Ly';

-- PHẦN 3: TRUY VẤN DỮ LIỆU

/*
Câu 5: Truy vấn cơ bản

1.Lấy ra danh sách các bác sĩ thuộc chuyên khoa (specialization) là "Noi khoa".
*/

select *
from doctors 
where specialization like 'Noi khoa';


/*
2.Lấy ra danh sách bệnh nhân là "Nam" và có tuổi (age) trên 30
*/

select *
from patients
where age >30 and gender like 'Nam';


/*
3.Tìm kiếm các bác sĩ có tên chứa chữ "Hung".
*/

select *
from doctors 
where doctor_name like '%Hung';

/*
4. Lấy ra danh sách các bệnh nhân sắp xếp theo tuổi (age) giảm dần.
*/

select *
from patients
order by age desc;

/*
Lấy ra thông tin của 3 lịch khám mới nhất.
*/

select *
from appointments
order by appointment_date desc
limit 3;

/*
Câu 6: Truy vấn nhiều bảng

1.Lấy ra danh sách gồm: Tên bệnh nhân (patient_name), Tên bác sĩ (doctor_name), 
Ngày khám (appointment_date) và Chẩn đoán (diagnosis).
*/

select p.patient_name,d.doctor_name,a.appointment_date,a.diagnosis
from appointments a join doctors d on a.doctor_id=d.doctor_id
join patients p on a.patient_id=p.patient_id;

/*
2.Lấy ra tên bệnh nhân và chuyên khoa của bác sĩ mà bệnh nhân đó đã khám.
*/

select p.patient_name , d.specialization
from appointments a join doctors d on a.doctor_id=d.doctor_id
join patients p on a.patient_id=p.patient_id;


/*
3.Hiển thị tên bác sĩ và chẩn đoán của những lịch khám trong tháng 01/2024.
*/

select d.doctor_name, a.diagnosis ,a.appointment_date
from appointments a join doctors d on a.doctor_id=d.doctor_id
join patients p on a.patient_id=p.patient_id
where appointment_date like '2024-01-%% %%:%%:%%';

/*
4.Hiển thị danh sách các bệnh nhân đã khám tại chuyên khoa "Nhi khoa".
*/

select p.* , d.specialization
from appointments a join doctors d on a.doctor_id=d.doctor_id
join patients p on a.patient_id=p.patient_id
where specialization like 'Nhi khoa';


/*
Câu 7: Truy vấn gom nhóm

1.Thống kê số lượng bác sĩ theo từng chuyên khoa (specialization).
*/

select count(d.specialization) as so_luong_bac_si_theo_tung_khoa,d.specialization
from doctors d
group by specialization;


/*
2.Tính mức lương trung bình (salary) của tất cả các bác sĩ trong phòng khám.

**em nghĩ câu này định hỏi là tb theo tưng khoa mà đề ghi theo phòng khám thì là toàn bộ bác sĩ rồi ạ 
*/

select avg(salary) as trung_binh_luong_bac_si_phong_kham
from doctors ;


/*
3.Tìm những chuyên khoa (specialization) có từ 2 bác sĩ trở lên.
*/

select d.specialization ,count(d.specialization) 
from doctors d
group by specialization
having count(d.specialization) >= 2  ;

/*
Câu 8: Truy vấn lồng 

1.Tìm thông tin bác sĩ (doctor_name, salary) có mức lương cao nhất.
  - ta cần tìm thông tin bác sĩ cao nhất 
  - cần tìm lương cao nhất của bác sĩ 
*/


select d.doctor_name, d.salary
from doctors d 
group by doctor_id
having d.salary >=
				(select max(d.salary)
				from  doctors d
				group by doctor_id
				order by max(d.salary) desc
                limit 1) ;
                
/*
2.Lấy ra danh sách các bệnh nhân đăng ký khám nhiều lần nhất.
  - tính tổng lịch khám theo từng bệnh nhân
  - lấy ra bệnh nhân có số lận lịch khám nhiều nhất 
  - so sánh lại lại 
*/

select p.* , count(a.appointment_date)
from patients p join appointments a on p.patient_id=a.patient_id
group by patient_id
having count(a.appointment_date) >=
			(select count(a.appointment_date) 
			from appointments a
			group by patient_id
			limit 1 )  
;

