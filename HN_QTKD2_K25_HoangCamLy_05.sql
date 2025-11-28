   /* Phần 1:  THIẾT KẾ VÀ KHỞI TẠO CSDL */
-- Câu 1: Tạo CSDL và các bảng 
-- Tạo cơ sở dữ liệu
create database AirlineManagement;
use AirlineManagement;

-- Tạo các bảng
create table Passengers (
	PassengerId varchar (10) primary key,
    FullName varchar (100) not null,
    PassportNumber varchar (20) unique,
    Nationality varchar (50)
);

create table Flights (
	FlightId VARCHAR (10) primary key,
    DepartureCity varchar (50) not null,
    ArrivalCity varchar (50) not null,
    FlightDate date,
    FlightTime time
);

create table Tickets (
    PassengerId varchar (10),
    FlightId varchar (10),
    Class enum ('PhoThong', 'ThuongGia'),
    Price decimal (15,2),
    foreign key (PassengerId) references Passengers (PassengerId),
    foreign key (FlightId) references Flights (FlightId),
    primary key (PassengerId, FlightId)
);

   /* Phần 2: THAO TÁC DỮ LIỆU */
-- Câu 2: Thêm dữ liệu
insert into Passengers (PassengerId, FullName, PassportNumber, Nationality)
values ('HK01', 'Nguyen Van Hung', 'B1234567', 'Viet Nam'),
('HK02', 'John Smith', 'C9876543', 'USA'),
('HK03', 'Tran Thi Mai', 'B2345678', 'Viet Nam'),
('HK04', 'Lee Min Ho', 'K1122334', 'Korea'),
('HK05', 'Pham Van Tuan', 'B3456789', 'Viet Nam');
select * from Passengers;

insert into Flights (FlightId, DepartureCity, ArrivalCity, FlightDate, FlightTime)
values ('VN100', 'Ha Noi', 'Da Nang', '2023-10-20', '08:00:00'),
('VN200', 'Ho Chi Minh', 'Ha Noi', '2023-10-21', '14:30:00'),
('VJ300', 'Ha Noi', 'Tokyo', '2023-10-22', '23:00:00');
select * from Flights;

insert into Tickets (PassengerId, FlightId, Class, Price)
values ('HK01', 'VN100', 'PhoThong', 1500000),
('HK01', 'VN200', 'ThuongGia', 3000000),
('HK02', 'VN100', 'PhoThong', 1500000),
('HK03', 'VN200', 'PhoThong', 1200000),
('HK03', 'VJ300', 'PhoThong', 5000000),
('HK04', 'VJ300', 'ThuongGia', 10000000),
('HK05', 'VN100', 'PhoThong', 1400000);
select * from Tickets;

-- Câu 3:
	set sql_safe_updates = 0;
    update Flights
	set FlightTime = '09:00:00'
	where FlightId = 'VN100';
	
    update Tickets
	set Price = 500000
	where PassengerId = 'HK04';
    
    DELETE FROM Tickets
	WHERE PassengerId = 'HK02' AND FlightId = 'VN100';
    
    /* Phần 3: TRUY VẤN DỮ LIỆU */
-- Câu 4: 
	select T1.PassengerId, T1.FullName
	from Passengers AS T1
	JOIN Tickets AS T2 ON T1.PassengerId = T2.PassengerId
	where T2.Class = 'ThuongGia';
		

    
    



















