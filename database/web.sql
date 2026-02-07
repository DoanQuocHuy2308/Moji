create database web ;
use web;

UNLOCK TABLES;

insert into vaitro(maVT, tenVT, createdAt, updatedAt)
values('A00', 'admin', now(), now()),
		('U11', 'user', now(), now());

insert into nguoidung(maND, tenND, diaChi, ngaySinh, sdt, email, taiKhoan, matKhau, anhND, maVT, createdAt, updatedAt)
values
('admin-001', 'Nguyễn Văn Admin', 'Hà Nội', '1990-05-15', '0912345678', 'admin@example.com', 'admin', 'e10adc3949ba59abbe56e057f20f883e', '[]', 'A00', now(), now()),
('user-001', 'Trần Thị User', 'TP Hồ Chí Minh', '2000-08-20', '0987654321', 'user@example.com', 'user', 'e10adc3949ba59abbe56e057f20f883e', '[]', 'U11', now(), now());
        
select * from vaitro;
select * from nguoidung;
select * from hoadonban;
        


