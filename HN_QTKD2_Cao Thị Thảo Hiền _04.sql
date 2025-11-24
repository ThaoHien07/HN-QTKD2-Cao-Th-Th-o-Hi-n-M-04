/*
*/
CREATE DATABASE  HospitalManagement;
USE HospitalManagement;

-- Tạo bảng Patients 
CREATE TABLE Patients(
	Patientid VARCHAR (10) PRIMARY KEY,
	FullName VARCHAR (100) NOT NULL,
	DOB DATE,
	Gender ENUM('Nam', 'Nu') DEFAULT 'Nam',
	PhoneNumber VARCHAR (15) UNIQUE
);

-- Tạo bảng Doctors
 CREATE TABLE Doctors(
	Doctorid VARCHAR (10) PRIMARY KEY,
	Fullname VARCHAR (100) NOT NULL,
	Specialization VARCHAR (50),
	YearsOfExperience INT  
);

-- Tạo bảng MedicalRecords (thực thể yếu)
CREATE TABLE MedicalRecords (
    PatientId VARCHAR(10),
    DoctorId VARCHAR(10),
    ExamDate DATE,
    Diagnosis VARCHAR(255),
    Fee DECIMAL(10,2),
    PRIMARY KEY (Patientid, Doctorid),
    FOREIGN KEY (Patientid) REFERENCES Patients(Patientid),
    FOREIGN KEY (Doctorid) REFERENCES Doctors(Doctorid)
);

-- Thêm dữ liệu vào bảng Patients
INSERT INTO Patients
 VALUES('BN01', 'Nguyen Van An', '1990-01-01', 'Nam', '0901111111'),
	('BN02', 'Tran Thi Binh', '1995-05-05', 'Nu', '0902222222'),
	('BN03', 'Le Van Cuong', '1985-08-20', 'Nam', '0903333333'),
	('BN04', 'Pham Thi Dung', '2000-12-10', 'Nu', '0904444444'),
	('BN05', 'Hoang Van Em', '1998-02-28', 'Nam', '0905555555');

-- Thêm dữ liệu vào bảng Doctors
INSERT INTO Doctors
 VALUES ('BS01', 'Dr. House', 'Noi Khoa', 10),
	('BS02', 'Dr. Strange', 'Ngoai Khoa', 15),
	('BS03', 'Dr. Watson', 'Nhi Khoa', 5);

-- Thêm dữ liệu vào bảng MedicalRecords
INSERT INTO MedicalRecords 
VALUES ('BN01', 'BS01', '2023-05-01', 'Viem Hong', 500.00),
	('BN01', 'BS02', '2023-05-05', 'Gay Xuong', 1500.00),
	('BN02', 'BS01', '2023-06-10', 'Cam Cum', 300.00),
	('BN02', 'BS03', '2023-06-12', 'Sot Xuat Huyet', 800.00),
	('BN03', 'BS02', '2023-07-01', 'Dau Ruot Thua', 2000.00),
	('BN04', 'BS01', '2023-07-05', 'Dau Dau', 400.00),
	('BN05', 'BS01', '2023-07-10', 'Roi loan tieu hoa', 450.00);

-- Cập nhật số năm kinh nghiệm của bác sĩ BS01 thành 12
UPDATE Doctors
	SET YearsOfExperience = 12
	WHERE Doctorid = 'BS01';

-- Sửa chẩn đoán của BN01 với BS02 thành 'Gay Xuong Tay'
UPDATE MedicalRecords
	SET Diagnosis = 'Gay Xuong Tay'
	WHERE Patientid = 'BN01' AND Doctorid = 'BS02';

-- Xóa hồ sơ khám bệnh của BN05 với BS01
DELETE FROM MedicalRecords
WHERE Patientid = 'BN05' AND Doctorid = 'BS01';

-- 1. Danh sách bệnh nhân nam
SELECT Patientid, FullName, DOB
	FROM Patientsmedicalrecords
	WHERE Gender = 'Nam';

-- 2. Lấy danh sách bác sĩ chuyên khoa 'Noi Khoa'
SELECT DoctorId, FullName, Specialization
	FROM Doctors
	WHERE Specialization = 'Noi Khoa';

-- 3. Các lượt khám có chi phí > 1000
SELECT Patientid, Doctorid, Fee
	FROM MedicalRecords
	WHERE Fee > 1000;

-- 4. Bệnh nhân có tên chứa 'Thi'
SELECT *
	FROM Patients
	WHERE FullName LIKE '%Thi%';

-- 5. Danh sách lượt khám sắp xếp theo chi phí giảm dần
SELECT *
	FROM MedicalRecords
	ORDER BY Fee DESC;

-- 6. Thông tin bác sĩ ít kinh nghiệm nhất
SELECT *
	FROM Doctors
	ORDER BY YearsOfExperience ASC
	LIMIT 1;

-- 1. Đếm số lượng bệnh nhân theo từng năm sinh
SELECT YEAR(DOB) AS NamSinh, COUNT(*) AS SoLuong
	FROM Patients
	GROUP BY YEAR(DOB);

-- 2. Tổng doanh thu mà từng bác sĩ mang lại
SELECT Doctorid, SUM(Fee) AS TongDoanhThu
	FROM MedicalRecords
	GROUP BY Doctorid;

-- 3. Liệt kê bác sĩ đã khám cho ít nhất 2 bệnh nhân
SELECT Doctorid
	FROM MedicalRecords
	GROUP BY Doctorid
	HAVING COUNT(DISTINCT Patientid) >= 2;






