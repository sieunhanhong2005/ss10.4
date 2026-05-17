
/*	Giải pháp 1 (Single Indexes): Tạo 2 chỉ mục độc lập trên hai cột khác nhau: CREATE INDEX idx_drug_name ON pharmacy_inventory(drug_name); và CREATE INDEX idx_expiry_date ON pharmacy_inventory(expiry_date);.
	Giải pháp 2 (Composite Index): Tạo 1 chỉ mục tổ hợp duy nhất chứa cả hai cột theo thứ tự ưu tiên: CREATE INDEX idx_drug_name_expiry ON pharmacy_inventory(drug_name, expiry_date);.
	GP1: 
    - Tốc độ đọc : Trung bình. MySQL thường chỉ chọn được 1 chỉ mục tốt nhất để dùng (hoặc mất công hợp nhất - Index Merge), hệ thống vẫn phải lọc tiếp ở bảng vật lý.
    - Tốc độ ghi: Chậm hơn. Mỗi khi có thuốc mới hoặc cập nhật, hệ thống phải mất công cập nhật, phân tán lại cấu trúc trên 2 cây Index riêng lẻ.
    - Dung lượng lưu trữ: Tốn tài nguyên hơn vì phải lưu trữ cấu trúc dữ liệu, metadata và các nút cho 2 cây chỉ mục độc lập.
	GP2:
    -Tối ưu tối đa. MySQL quét trực tiếp trên một cây chỉ mục duy nhất cho cả 2 điều kiện cùng lúc, định vị dữ liệu tức thì.
    Nhanh hơn. Chỉ cần cập nhật và duy trì cấu trúc cho 1 cây chỉ mục duy nhất, giảm bớt chi phí ghi đĩa.
    Tiết kiệm dung lượng hơn vì gom chung dữ liệu của cả 2 cột vào cùng một cấu trúc chỉ mục.
*/
USE rikkei_clinic_db;
CREATE INDEX idx_drug_name_expiry ON pharmacy_inventory(drug_name, expiry_date);
EXPLAIN SELECT inventory_id, drug_name, batch_number, expiry_date, quantity
FROM pharmacy_inventory
WHERE drug_name = 'Paracetamol' AND expiry_date <= '2026-12-31';
EXPLAIN SELECT inventory_id, drug_name, batch_number, expiry_date, quantity
FROM pharmacy_inventory
WHERE drug_name LIKE 'Paracetamol%';