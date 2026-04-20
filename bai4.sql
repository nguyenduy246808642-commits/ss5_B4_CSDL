 -- giai phap 1
  select * from orders
  where cause = 'KHACH_HUY'
	or cause = 'QUAN_DONG_CUA'
	or cause = 'KHONG_CO_TAI_XE'
    or cause = 'BOM_HANG';
    
    -- giai phap 1 này khiến code bị dài và khó đọc, nếu muốn mở rộng sẽ rất rối, và nếu so vơi giải pháp còn
    -- lại sẽ không tối uư bằng
    
-- giai pháp 2
select * from orders
where cause in ('KHACH_HUY', 'QUAN_DONG_CUA', 'KHONG_CO_TAI_XE', 'BOM_HANG');

	-- giai pháp 2 gọn hơn, nếu muốn mửo rộng cungx tốt hơn, và hiêuj năng cũng sẽ tối ưu hơn
    
    -- => chọn cách 2 sẽ tối ưu hơn
    
    -- nếu mảng rỗng thì mình có thể sử dụng if else nếu mảng rỗng thì ta cũng sẽ return lại, không gọi SQL nữa, trả luôn về danh sách rỗng