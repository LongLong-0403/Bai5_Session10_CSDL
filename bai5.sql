-- Chi nhánh miền Bắc
CREATE TABLE Records_North (
    Record_ID INT PRIMARY KEY,
    Patient_Name VARCHAR(100),
    Diagnosis TEXT,
    Record_Date DATE
);

-- Chi nhánh miền Nam
CREATE TABLE Records_South (
    Record_ID INT PRIMARY KEY,
    Patient_Name VARCHAR(100),
    Diagnosis TEXT,
    Record_Date DATE
);
INSERT INTO Records_North VALUES
(1, 'Nguyen Van A', 'Flu', '2026-04-28'),
(2, 'Tran Van B', 'Fever', '2026-04-29');

INSERT INTO Records_South VALUES
(1, 'Le Thi B', 'Cold', '2026-04-28'),
(3, 'Pham Van C', 'Cough', '2026-04-30');

CREATE VIEW National_Record_View AS
SELECT 
    Record_ID,
    Patient_Name,
    Diagnosis,
    Record_Date,
    'North' AS Branch_Name
FROM Records_North

UNION ALL

SELECT 
    Record_ID,
    Patient_Name,
    Diagnosis,
    Record_Date,
    'South' AS Branch_Name
FROM Records_South;

/*
UNION ALL
Gộp dữ liệu từ 2 bảng
GIỮ NGUYÊN tất cả bản ghi (không loại trùng)
Cột ảo Branch_Name
Tự thêm vào:
'North' cho bảng North
'South' cho bảng South
*/

SELECT * FROM National_Record_View;

-- Xử lý xung đột (trùng ID)
/*
Nếu Record_ID trùng thì có mất dữ liệu không?
 Câu trả lời: KHÔNG
 Database sẽ:
Giữ lại toàn bộ dữ liệu
Không loại bỏ dòng trùng
 Do đó:
Record_ID = 1 xuất hiện 2 lần (North + South)
*/
-- KET LUAN 
/*
View sử dụng UNION ALL cho phép tổng hợp dữ liệu từ nhiều nguồn mà không làm mất dữ liệu, 
kể cả khi có trùng khóa chính giữa các bảng.
 Tuy nhiên, điều này cũng có thể dẫn đến xung đột định danh, vì vậy cần có chiến lược quản lý
 ID phù hợp để đảm bảo tính nhất quán toàn hệ thống.

*/