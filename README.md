# Trung Phan LabQC v1.0.0 — Phần Mềm Kiểm Soát Chất Lượng & Tính Kết Quả Phân Tích (Miễn Phí · Mã Nguồn Mở MIT)

> **Tác giả:** Trung Phan AI — Trạm AI Bình Dân  
> **Bản dùng thử trực tiếp (không cần cài đặt):** https://trungphanshop.phanduytrung1996.workers.dev/quan-ly-qlcl-lab.html

## Tính năng chính trong v1.0.0
1. **Tổng quan chất lượng mẫu & tỷ lệ đạt chuẩn:** Biểu đồ tỷ lệ Đạt theo từng chỉ tiêu + cảnh báo mẫu không đạt, mẫu lệch lặp và hóa chất sắp hết hạn.
2. **Sổ tính kết quả phân tích 2 lần lặp (`KQPT`):** Nhập `Lần 1` & `Lần 2` → tự động tính **Trung bình**, **Độ lệch lặp `|L1 − L2|`** và gắn nhãn tức thì **`ĐẠT` / `LỆCH LẶP` / `KHÔNG ĐẠT`** theo ngưỡng chuẩn `Min – Max`.
3. **Nhật ký kiểm tra cân & thiết bị đo:** Nhập giá trị chuẩn và giá trị đọc được → tự tính sai số thực và so với ngưỡng sai số cho phép (`±`).
4. **Kho hóa chất, thuốc thử & cảnh báo hạn dùng 30 ngày:** Theo dõi tồn tối thiểu và tự động tô màu cảnh báo đỏ/vàng với dung dịch chuẩn sắp hết hạn.
5. **Tùy biến ngưỡng chỉ tiêu & xuất Phiếu KQPT Word / Excel:** Xuất sổ `.csv` (UTF-8) và **Phiếu Kết Quả Phân Tích Word (`.doc`)** chuẩn Times New Roman có sẵn khung chữ ký KTV & Phụ trách QLCL, kèm sao lưu/khôi phục `.json`.

## Hai cách sử dụng (100% miễn phí)
- **Cách 1 — Dùng ngay trên trình duyệt (Bản Lite):** Mở link trên, bấm **Nạp dữ liệu mẫu** để xem cách tính tự động, sau đó bấm **Xóa trắng để nhập mới**. Dữ liệu lưu hoàn toàn trên máy của bạn (`localStorage`).
- **Cách 2 — Tự cài lên Cloudflare riêng của phòng Lab / xưởng (Bản Full D1 — 0đ):**
  1. Tải thư mục này về máy (cần cài sẵn Node.js).
  2. Bấm đúp `cai-dat.cmd` để tạo cơ sở dữ liệu Cloudflare D1 riêng và đưa lên mạng miễn phí.
  3. Khi có bản cập nhật mới (`v1.0.1`, `v1.0.2`...), bấm đúp `cap-nhat.cmd` — dữ liệu cũ được giữ nguyên.

## Nguyên tắc chia sẻ & May đo riêng
- **Tính năng phục vụ chung cho cộng đồng:** Hoàn toàn miễn phí (giấy phép MIT). Rất mong nhận góp ý lỗi và đề xuất tính năng tại Nhóm Facebook [Trạm AI Bình Dân](https://www.facebook.com/groups/1475668587266042).
- **Nhu cầu may đo riêng** theo đúng tiêu chuẩn nội bộ ISO 17025 / TCVN, công thức chuẩn độ/quang phổ riêng hoặc biểu mẫu COA riêng của nhà máy/phòng thí nghiệm (không chia sẻ công khai): Liên hệ trực tiếp Fanpage [Trung Phan AI - Trạm AI Bình Dân](https://www.facebook.com/profile.php?id=61597516460862).
