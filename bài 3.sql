use session_11;
-- Xác định input và output
-- In
-- p_total_cost -> DECIMAL (tổng chi phí)
-- p_patient_type -> VARCHAR ('BHYT', 'VIP', 'THUONG')

-- Out
-- p_final_amount -> số tiền phải thu
-- p_message -> thông báo trạng thái

delimiter //
create procedure CalculateFinalAmount(
    IN p_total_cost decimal(18,2),
    IN p_patient_type varchar(20),
    OUT p_final_amount decimal(18,2),
    OUT p_message varchar(100)
)
begin 
	-- Kiêm tra số tiền nhập vào
	if p_total_cost < 0 then 
		set p_final_amount = 0;
        set p_message ='Lỗi: Chi phí không hợp lệ';
    else 
		if p_patient_type= 'BHYT' then 
			set p_final_amount = p_total_cost * 0.2;
        elseif   p_patient_type= 'VIP' then 
			set p_final_amount = p_total_cost * 0.9;
		else 
			set p_final_amount = p_total_cost;
            end if;
			set p_message ='Đã tính toán xong';
	end if;
end;//
-- tets
call CalculateFinalAmount(1000000, 'BHYT', @amount, @msg);
select @amount, @msg;

CALL CalculateFinalAmount(1000000, 'VIP', @amount, @msg);
select @amount, @msg;

CALL CalculateFinalAmount(1000000, 'THUONG', @amount, @msg);
select @amount, @msg;

