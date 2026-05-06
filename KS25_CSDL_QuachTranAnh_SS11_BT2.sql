drop database if exists ss11b2;
create database ss11b2;
use ss11b2;

create table inventory(
item_id int primary key auto_increment,
item_name varchar(50) not null,
quantity int not null
);
INSERT INTO inventory (item_name, quantity) VALUES
('Khẩu trang y tế 3 lớp', 5000),
('Găng tay cao su (Hộp 100 cái)', 200),
('Dung dịch sát khuẩn tay 500ml', 150),
('Bông băng y tế tiệt trùng', 300),
('Kim tiêm dùng một lần 5ml', 1000),
('Nhiệt kế hồng ngoại', 25),
('Máy đo huyết áp điện tử', 15),
('Cồn y tế 70 độ (Chai 1 lít)', 80),
('Que đè lưỡi gỗ', 500),
('Băng dán cá nhân (Hộp)', 120);

delimiter //
create procedure AddInventory (
	in p_item_id int,
    in p_quantity int
)
begin
	update inventory 
    set quantity = quantity + p_quantity
    where p_item_id = item_id;
end
// delimiter ;

-- call AddInventory(10,-2);
/*
Lý do gây mất hàng: 
+ Chưa validate dữ liệu số lượng hàng đưa vào -> Có thể có số lượng âm
-> gây thất thoát
*/
drop procedure AddInventory;

delimiter //
create procedure AddInventory2(
	in p_item_id int,
	in p_quantity int,
    out p_ann varchar(100)
)
begin
    
    if
    p_quantity > 0 then
    update inventory 
    set quantity = quantity + p_quantity
    where p_item_id = item_id;
    set p_ann = 'Updated';
	else
    set p_ann = 'Amount can not lower or equal  0';
    end if;
    
    select * from inventory;
end
// delimiter ;
set @ann = '';
call AddInventory2(10,-10,@ann);
select @ann;
call AddInventory2(10,10,@ann);
select @ann;