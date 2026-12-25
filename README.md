# BKAV Token Doctor

Script nhỏ cho máy có cài BkavCA Token: xem log có phình ăn hết ổ đĩa không, và hẹn kiểm tra hằng tuần.

> Công cụ cộng đồng, **không chính thức**, không liên quan tới Bkav.

**Chỉ đọc** với phần mềm BkavCA: không xoá, không sửa, không tắt, không đụng chữ ký số. Không cần quyền admin, không kết nối mạng, không có file `.exe`. Toàn bộ mã nằm trong một file `.ps1`, cứ mở ra đọc.

## Vì sao có

Một sáng đẹp trời, ổ C 1,8 TB báo **còn 11 GB** 🙃 Nhờ mấy anh em AI (Claude Code) đi dò xem ai ăn hết chỗ, thì giữa đám nghi phạm lòi ra một file log **10,9 GB** của BkavCA Token Manager.

![Biểu đồ số lượt ghi log mỗi ngày](docs/log-phinh.png)

Mở ra coi thì hơn 182 triệu lượt ghi, gần như chỉ lặp đúng 2 câu:

```
  [INFO]    Removed!!!
  [INFO]    removed WaitForSlotEventBkavCAv2S
```

Dọn xong thì AI viết luôn cái tool này, để anh em xài token khỏi bị như tui.

Nói cho công bằng: đây là quan sát trên **một máy** Windows 11, bản 2.8.0.32. Tui chưa biết chắc nguyên nhân, máy bạn có thể không bị. Tui không thấy dấu hiệu mã độc, Windows Defender quét cũng sạch. Đừng vì vậy mà gỡ phần mềm bạn đang cần để ký số.

## Chạy thật trông vầy

![Cửa sổ kết quả sau khi đã dọn log](docs/chay-that.png)

Ảnh chụp trên chính máy đó, sau khi đã dọn log. Tool **phát hiện và nhắc**, còn dọn thì bạn tự làm theo hướng dẫn bên dưới.
## Dùng

Tải về, giải nén vào một thư mục cố định rồi bấm đúp:

| File | Làm gì |
|---|---|
| `Kiem-tra.bat` | Kiểm tra ngay |
| `Dat-lich-hang-tuan.bat` | Hẹn kiểm tra 9h sáng thứ Hai, log phình mới hiện thông báo |
| `Bo-lich.bat` | Bỏ hẹn |

Đến giờ hẹn, một cửa sổ PowerShell sẽ hiện vài giây rồi tự tắt. Máy đang tắt thì lần mở sau sẽ chạy bù.

Mặc định cảnh báo khi log quá 200 MB. Đổi ngưỡng: `.\BkavTokenDoctor.ps1 -MaxMB 500` (thêm `-DatLich` để lịch dùng ngưỡng mới). Mã thoát: `0` ổn, `1` lỗi, `2` có log phình.

Các file `.bat` gọi PowerShell với `-ExecutionPolicy Bypass` để chạy được script tải từ mạng. Tuỳ chọn này chỉ áp dụng cho lần chạy đó, không đổi cài đặt của máy.

## Log bị phình thì sao

1. Đừng làm lúc đang ký số. Thoát BkavCA Token Manager.
2. Mở thư mục mà tool báo, tự xem rồi xoá đúng file log đó. Windows báo file đang được dùng thì khởi động lại máy rồi thử lại.
3. Báo hãng để được sửa gốc. Log có thể chứa **mã số thuế và số seri token**, đừng đăng công khai.

Giấy phép MIT.