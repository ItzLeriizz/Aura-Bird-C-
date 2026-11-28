# 🪽 AURA BIRD (C++) - FLAPPY BIRD EDITION

Game **Aura Bird** được viết hoàn toàn bằng **C++** dựa trên lối chơi kinh điển của **Flappy Bird**, kết hợp phong cách **"Aura"** (hào quang tỏa sáng, thăng cấp sức mạnh, điểm số Aura và hiệu ứng hạt phát sáng tuyệt đẹp).

---

## ✨ Điểm Nổi Bật Của Game

1. **Hiệu Ứng Hào Quang Aura Độc Đáo**:
   - Chú chim bay kèm theo vầng hào quang Aura xoay quanh và các tia lửa năng lượng.
   - Khi vỗ cánh nhảy lên sẽ giải phóng luồng sóng xung kích năng lượng Aura.
   - Luồng hạt bụi Aura phát sáng lướt theo sau đuôi chim.
   - Chữ thông báo nổi lơ lửng `+100 AURA`, `★ CẤP ĐỘ AURA MỚI!` bay lên khi vượt ống.

2. **Hệ Thống Thăng Hạng Aura (Aura Ranks)**:
   - 🥉 **0 - 2 điểm**: *Aura Tân Thủ* (Hào quang vàng ấm)
   - 🟢 **3 - 6 điểm**: *Aura Lục Ngọc* (+500 Aura, năng lượng ngọc lục bảo)
   - 💎 **7 - 11 điểm**: *Aura Lam Thạch* (+1000 Aura, plasma lam sáng rực)
   - 🔮 **12 - 19 điểm**: *Aura Tử Quang* (+2500 Aura, tím ma thuật cực cuốn)
   - 👑 **20+ điểm**: *Aura Thần Thánh* (+9999 Aura, vũ trụ đa sắc hoàng kim)

3. **Đồ Họa Chuẩn 60 FPS Chống Nháy (Double Buffering)**:
   - Sử dụng Windows GDI thuần với kỹ thuật **Double Buffering**, không phụ thuộc bất kỳ thư viện ngoài hay DLL nào (như SDL2, SFML, Raylib).
   - Bầu trời chuyển sắc động (Dynamic Sky Gradient) theo từng cấp độ Aura của chim.
   - Mây trôi bồng bềnh và dãy núi mờ phía xa tạo hiệu ứng thị sai (Parallax Background).
   - Ống nước kiểu Mario kinh điển có viền, nắp ống và vạch phản quang sáng tối.

4. **Âm Thanh Tích Hợp Sẵn (Procedural Sound Synthesizer)**:
   - Tự động sinh dữ liệu sóng âm WAV trong bộ nhớ RAM lúc khởi động (không cần tải file mp3/wav bên ngoài):
     - Âm vỗ cánh lướt Aura
     - Âm chuông ghi điểm
     - Âm hợp âm 3 nốt thăng cấp Aura thần thánh
     - Âm va chạm Game Over
   - Có phím tắt bật/tắt âm thanh nhanh.

5. **Lưu Kỷ Lục (High Score)**:
   - Tự động lưu và đọc kỷ lục điểm số cao nhất từ file `highscore.txt`.

---

## 🎮 Cách Chơi & Phím Điều Khiển

| Phím / Thao Tác | Hành Động |
| :--- | :--- |
| **[SPACE]** hoặc **[Mũi tên Lên ↑]** hoặc **Click Chuột Trái** | Chim vỗ cánh bay lên / Bắt đầu game / Chơi lại khi Game Over |
| **[P]** | Tạm dừng (Pause) hoặc tiếp tục chơi |
| **[M]** | Bật / Tắt âm thanh (Mute/Unmute) |
| **[R]** | Chơi lại ngay lập tức |
| **[ESC]** | Thoát game |

---

## 📁 Cấu Trúc Dự Án

```
aura bird c++/
├── AuraBird.exe           # Bản game đồ họa Windows Win32 hoàn chỉnh (Chạy trực tiếp)
├── AuraBird_Console.exe   # Bản game trên giao diện Console Terminal (Tặng kèm)
├── build.bat              # Script 1-click tự động biên dịch dự án
├── run.bat                # Phím tắt chạy bản đồ họa AuraBird.exe
├── run_console.bat        # Phím tắt chạy bản Console
├── highscore.txt          # File lưu kỷ lục điểm cao nhất
├── README.md              # Tài liệu hướng dẫn
└── src/
    ├── main.cpp           # Mã nguồn C++ bản đồ họa chính
    └── console_bird.cpp   # Mã nguồn C++ bản Console
```

---

## 🛠 Hướng Dẫn Tự Biên Dịch (Build)

Bạn có thể chạy ngay file **`AuraBird.exe`** hoặc nếu muốn tự biên dịch lại từ mã nguồn:

### Cách 1: Dùng script `build.bat` (Khuyên dùng)
- Nhấp đúp chuột vào file **`build.bat`**.
- Script sẽ tự động phát hiện trình biên dịch Microsoft Visual Studio (MSVC) hoặc MinGW (g++) có sẵn trên máy và tạo ra file thực thi chỉ trong 2-3 giây!

### Cách 2: Bằng dòng lệnh MSVC (Developer Command Prompt)
```cmd
cl /O2 /EHsc /std:c++20 /utf-8 /Fe:AuraBird.exe src\main.cpp user32.lib gdi32.lib winmm.lib msimg32.lib /link /SUBSYSTEM:WINDOWS
```

### Cách 3: Bằng MinGW (g++)
```cmd
g++ -O2 -std=c++20 src/main.cpp -o AuraBird.exe -mwindows -luser32 -lgdi32 -lwinmm -lmsimg32
```
