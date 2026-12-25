<#
  BKAV Token Doctor - công cụ cộng đồng, KHÔNG chính thức, không liên quan tới Bkav.
  CHỈ ĐỌC với phần mềm BkavCA: không xoá, không sửa, không tắt, không gửi dữ liệu đi đâu.
  Thứ duy nhất tool tạo ra là tác vụ hẹn giờ của chính nó, và chỉ khi bạn chạy -DatLich.
  Mã thoát: 0 = ổn, 1 = lỗi, 2 = có điều cần xem.  Giấy phép: MIT
#>
param(
  [int]$MaxMB = 200,   # log lớn hơn mức này thì cảnh báo
  [string]$Base,       # thư mục "Bkav Corporation", để trống là tự tìm
  [switch]$DatLich,    # hẹn kiểm tra 9h sáng thứ Hai hằng tuần
  [switch]$HuyLich,    # bỏ hẹn
  [switch]$DinhKy      # chế độ tác vụ hẹn giờ: có chuyện mới hiện hộp thoại
)
$task = 'BKAV Token Doctor'

if ($HuyLich) {
  if (-not (Get-ScheduledTask -TaskName $task -ErrorAction SilentlyContinue)) { Write-Host 'Chưa đặt lịch, không có gì để bỏ.'; exit 0 }
  try { Unregister-ScheduledTask -TaskName $task -Confirm:$false -ErrorAction Stop; Write-Host 'Đã bỏ lịch kiểm tra.' -ForegroundColor Green; exit 0 }
  catch { Write-Host "Không bỏ được lịch: $($_.Exception.Message)" -ForegroundColor Red; exit 1 }
}
if ($DatLich) {
  try {
    $arg = '-NoProfile -ExecutionPolicy Bypass -File "{0}" -DinhKy -MaxMB {1}' -f $PSCommandPath, $MaxMB
    $a = New-ScheduledTaskAction -Execute "$env:SystemRoot\System32\WindowsPowerShell\v1.0\powershell.exe" -Argument $arg
    $t = New-ScheduledTaskTrigger -Weekly -DaysOfWeek Monday -At 9am
    $s = New-ScheduledTaskSettingsSet -StartWhenAvailable -AllowStartIfOnBatteries -DontStopIfGoingOnBatteries -ExecutionTimeLimit (New-TimeSpan -Minutes 15)
    Register-ScheduledTask -TaskName $task -Action $a -Trigger $t -Settings $s -Description 'Kiểm tra cỡ log BkavCA Token (chỉ đọc).' -Force -ErrorAction Stop | Out-Null
    Write-Host 'Đã hẹn kiểm tra 9h sáng thứ Hai hằng tuần. Có chuyện mới hiện thông báo.' -ForegroundColor Green
    Write-Host "Đừng dời file này đi chỗ khác, dời thì đặt lịch lại: $PSCommandPath"; exit 0
  } catch { Write-Host "Không đặt được lịch: $($_.Exception.Message)" -ForegroundColor Red; exit 1 }
}

$match = '\\Bkav Corporation\\(BkavCA |Egov Extension)'
if (-not $Base) {
  $Base = @(${env:ProgramFiles(x86)}, $env:ProgramFiles) | Where-Object { $_ } | ForEach-Object { Join-Path $_ 'Bkav Corporation' } | Where-Object { Test-Path -LiteralPath $_ } | Select-Object -First 1
}
if (-not $Base -or -not (Test-Path -LiteralPath $Base)) { Write-Host 'Không thấy bộ BkavCA trên máy này.' -ForegroundColor Green; exit 0 }

Write-Host "`n=== KIỂM TRA BKAV TOKEN (chỉ đọc) ===" -ForegroundColor Cyan
Write-Host ('Ổ {0} còn trống {1:n1} GB' -f $env:SystemDrive, ((New-Object IO.DriveInfo $env:SystemDrive).AvailableFreeSpace / 1GB))

# 1. Cỡ log
$logs = @(Get-ChildItem -LiteralPath $Base -Recurse -File -ErrorAction SilentlyContinue | Where-Object { '.txt', '.log', '.out' -contains $_.Extension } | Sort-Object Length -Descending)
$big = @($logs | Where-Object { $_.Length / 1MB -gt $MaxMB })
foreach ($f in $big) { Write-Host ('[!]   Log phình {0:n0} MB: {1}' -f ($f.Length / 1MB), $f.FullName) -ForegroundColor Red }
if (-not $big.Count) {
  $m = 0; if ($logs.Count) { $m = $logs[0].Length / 1MB }
  Write-Host ('[OK]  Log bình thường, file lớn nhất {0:n1} MB' -f $m) -ForegroundColor Green
}

# 2. Tự chạy cùng Windows (chỉ để biết, không phải lỗi)
$auto = @()
foreach ($k in 'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\Run', 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Run', 'HKLM:\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Run') {
  $i = Get-Item $k -ErrorAction SilentlyContinue
  if ($i) { $auto += @($i.GetValueNames() | Where-Object { "$($i.GetValue($_))" -match $match }) }
}
$auto = @($auto | Sort-Object -Unique)
$auto += @(Get-CimInstance Win32_Service | Where-Object { $_.PathName -match $match -and $_.StartMode -eq 'Auto' } | ForEach-Object { "$($_.Name) (dịch vụ)" })
if ($auto.Count) { Write-Host "[i]   Tự chạy cùng Windows: $($auto -join '; ')" } else { Write-Host '[i]   Không tự chạy cùng Windows' }

# 3. Đang chạy
$p = @(Get-Process | Where-Object { $_.Path -match $match })
Write-Host "[i]   Đang chạy: $($p.Count) tiến trình"

if (-not $big.Count) { Write-Host "`nỔn, không có gì phải lo." -ForegroundColor Green; exit 0 }
Write-Host "`nLog phình bất thường. Cách xử lý có trong README, tool không tự xoá giùm." -ForegroundColor Yellow
if ($DinhKy) {
  $msg = 'Log BkavCA đang chiếm {0:n1} GB:{1}{2}{1}{1}Mở README của BKAV Token Doctor để xem cách xử lý.' -f (($big | Measure-Object Length -Sum).Sum / 1GB), "`n", $big[0].FullName
  [void](New-Object -ComObject WScript.Shell).Popup($msg, 600, $task, 48)
}
exit 2