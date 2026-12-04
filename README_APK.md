# Hướng dẫn Build Signed APK cho Silly RNG

Bộ dự án này dùng **Capacitor** trỏ tới đường dẫn Web/OTA (`https://luachua678-design.github.io/silly-rng-web/`) kết hợp **GitHub Actions** để tự động biên dịch và ký số **Signed APK** trên mây (không cần cài Android Studio trên máy tính).

## Bước 1: Tạo Keystore cố định (để sau này update đè được bản APK cũ)
Chạy script có sẵn trong thư mục `scripts/`:
- Windows (PowerShell): `./scripts/create-keystore.ps1`
- macOS / Linux: `bash scripts/create-keystore.sh`

## Bước 2: Đưa 4 biến khóa vào GitHub Secrets
Trên kho GitHub của bạn, vào **Settings -> Secrets and variables -> Actions -> New repository secret**, thêm:
1. `ANDROID_KEYSTORE_BASE64`: Dán nội dung file `keystore_base64.txt`
2. `ANDROID_KEYSTORE_PASSWORD`: Mật khẩu keystore vừa đặt
3. `ANDROID_KEY_ALIAS`: `sillyrng-release`
4. `ANDROID_KEY_PASSWORD`: Mật khẩu key vừa đặt

*(Nếu bạn chưa kịp thêm Secret, workflow vẫn tự tạo keystore tạm để bạn test tải APK về cài thử ngay!)*

## Bước 3: Đẩy code lên GitHub và nhận Signed APK
1. Push toàn bộ thư mục này lên một repo GitHub (Public hoặc Private).
2. Vào tab **Actions** trên GitHub -> chọn **Build Signed Release APK** -> tải file `SillyRNG-Signed-APK` về cài lên điện thoại Android.
3. Từ nay về sau, mỗi khi bạn sửa game và cập nhật gói Web/OTA tại `https://luachua678-design.github.io/silly-rng-web/`, người chơi mở APK sẽ tự nhận phiên bản mới mà **không bao giờ phải tải lại file APK**.
