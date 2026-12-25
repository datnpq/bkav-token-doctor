# 🩺 BKAV Token Doctor

**Phòng khám tư cho file log bị béo phì.** Khám miễn phí, không kê đơn, không bán thực phẩm chức năng.

> Công cụ cộng đồng, **không chính thức**, không liên quan tới Bkav.

Tool này bắt mạch coi log của BkavCA Token có đang âm thầm ăn hết ổ đĩa của bạn không, và tái khám mỗi sáng thứ Hai. **Chỉ đọc**: không xoá, không sửa, không tắt gì của BkavCA, không đụng chữ ký số. Không cần quyền admin, không kết nối mạng, không có file `.exe`. Toàn bộ mã nằm trong một file `.ps1`, cứ mở ra đọc.

## Bệnh án

Sáng 25/12, người ta mở quà Giáng sinh, tui mở máy thấy ổ C 1,8 TB **còn 11 GB** 🎁

Nghi phạm đầu tiên: mấy bộ game. Nghi phạm thứ hai: Docker. Hai ông này đúng là béo thật, nhưng béo có lý do.

Rồi anh em AI lôi ra một file `.txt`. Một file **text**. Nặng **10,9 GB**.

Hồi hộp mở ra, tưởng bí kíp thất truyền. Bên trong là:

```
  [INFO]    Removed!!!
  [INFO]    removed WaitForSlotEventBkavCAv2S
  [INFO]    Removed!!!
  [INFO]    removed WaitForSlotEventBkavCAv2S
  [INFO]    Removed!!!
  ...
```

...và cứ thế **hơn 182 triệu lượt**. Ba dấu chấm than, lần nào cũng đủ ba. Báo "Removed" nhiệt tình vậy mà ổ đĩa không thấy trống thêm miếng nào.

![Biểu đồ số lượt ghi log mỗi ngày](docs/log-phinh.png)

Đỉnh cao phong độ là ngày 14/12: **14,1 triệu lượt ghi trong một ngày**, tính ra hơn 160 lượt mỗi giây. Tui đi làm chưa bao giờ chăm được như vậy.

**Nói nghiêm túc 10 giây:** đây là quan sát trên **một máy** Windows 11, bản 2.8.0.32. Tui chưa biết chắc nguyên nhân, máy bạn có thể không bị. Tui không thấy dấu hiệu mã độc, Windows Defender quét cũng sạch. Đừng vì vậy mà gỡ phần mềm bạn đang cần để ký số, tới hạn nộp thuế là hết cười.

## Sau điều trị

![Cửa sổ kết quả sau khi đã dọn log](docs/chay-that.png)

File 10,9 GB đã về vườn, file log to nhất còn lại chỉ 4,4 MB. Giảm cân kiểu này phòng gym nào cũng xin số.

## Hậu trường (ảnh chụp thật từ khung chat)

Tool, ảnh và cả cái README này do **Claude Code chạy Opus 5.6** làm, còn tui phụ trách khâu khó nhất: ngồi chê.

![Ảnh chat: chê README chưa hài](docs/chat-1-che-readme.png)

Làm xong nó còn tự khai lỗi, rồi dặn tui đi khoe cho đúng chuyên môn:

![Ảnh chat: tool bắt bệnh chứ không chữa bệnh](docs/chat-2-bat-benh.png)

Lời kết của chủ nhà:

![Ảnh chat: nhờ anh em Claude và Opus 5.6](docs/chat-3-loi-ket.png)

## Đi khám

Tải về, giải nén vào một thư mục cố định rồi bấm đúp:

| File | Làm gì |
|---|---|
| `Kiem-tra.bat` | Kiểm tra ngay |
| `Dat-lich-hang-tuan.bat` | Hẹn kiểm tra 9h sáng thứ Hai, log phình mới hiện thông báo |
| `Bo-lich.bat` | Bỏ hẹn |

Đến giờ hẹn, một cửa sổ PowerShell sẽ hiện vài giây rồi tự tắt. Máy đang tắt thì lần mở sau sẽ chạy bù.

Mặc định cảnh báo khi log quá 200 MB. Đổi ngưỡng: `.\BkavTokenDoctor.ps1 -MaxMB 500` (thêm `-DatLich` để lịch dùng ngưỡng mới). Mã thoát: `0` ổn, `1` lỗi, `2` có log phình.

Các file `.bat` gọi PowerShell với `-ExecutionPolicy Bypass` để chạy được script tải từ mạng. Tuỳ chọn này chỉ áp dụng cho lần chạy đó, không đổi cài đặt của máy.

## Khám ra bệnh rồi, chữa sao?

1. Đừng làm lúc đang ký số. Thoát BkavCA Token Manager.
2. Mở thư mục mà tool báo, tự xem rồi xoá đúng file log đó. Windows báo file đang được dùng thì khởi động lại máy rồi thử lại.
3. Báo hãng để được sửa gốc. Log có thể chứa **mã số thuế và số seri token**, đừng đăng công khai.

Giấy phép MIT: xài thoải mái, chia sẻ thoải mái. Ổ đĩa ai nấy giữ. 🫡