explain select patient_id, full_name, age, room_number
from patients
where full_name = 'tran thi b';

create index idx_patient_name on patients(full_name);

explain select patient_id, full_name, age, room_number
from patients
where full_name = 'tran thi b';

-- kết quả thay đổi sau khi tạo index:
-- cột 'type' thay đổi từ 'all' (full table scan) thành 'ref' (index lookup)
-- cột 'rows' giảm từ tổng số dòng của bảng xuống còn 1 (hoặc số ít dòng trùng tên)