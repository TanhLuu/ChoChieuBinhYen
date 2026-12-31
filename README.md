# Chợ Chiều Bình Yên

Game hành động 2D góc nhìn từ trên xuống, làm bằng **Godot 4.6** và **GDScript**. Người chơi bảo vệ khu chợ trước các đợt cướp phá cùng chú chó Cậu Vàng. Đồ án nhóm của môn học.

## Cách chơi

- Có khoảng 30 giây trước mỗi đợt để mua đồ, nâng cấp và sửa quầy hàng.
- Hai đợt cướp tấn công người chơi và các quầy hàng; cả hai đều có trùm.
- Tiền kiếm được dùng để mua thịt, rau, ớt, thuốc lào và nâng cấp vũ khí, giáp, mũ, ba lô.
- Cậu Vàng tự chiến đấu theo người chơi và có một kỹ năng do người chơi ra lệnh.
- Minigame Dino để kiếm thêm tiền.
- Tự động lưu và lưu thủ công trong phần cài đặt.

| Phím | Hành động |
|---|---|
| `W` `A` `S` `D` | Di chuyển |
| Chuột trái / phải | Chém / phóng lợn |
| `Space` | Né |
| `Z` | Kỹ năng của Cậu Vàng |
| `E` | Tương tác |
| `Tab` | Ba lô |
| `1` – `4` | Dùng ớt |
| Giữ `Q` / `E` / `R` / `F` + cuộn chuột | Chọn ớt / thịt / rau / thuốc lào |

## Tải game

Bản chơi trên Windows nằm ở trang [Releases](https://github.com/TanhLuu/ChoChieuBinhYen/releases/latest). Đẩy một tag như `v1.0.0` thì GitHub Actions sẽ build và đăng bản mới.

## Chạy dự án

1. Cài [Godot 4.6](https://godotengine.org/download) (bản tiêu chuẩn).
2. Chọn **Import** và mở `project.godot`.
3. Nhấn `F5`.

Kiểm tra mọi script và scene (GitHub Actions cũng chạy lệnh này):

```bash
godot --headless --path . --import
godot --headless --path . --script res://tools/check_project.gd
```

Các phím hỗ trợ kiểm thử (`Ctrl` + phím) chỉ hoạt động trong editor và bản debug.

## Cấu trúc

```
scenes/    # Menu, màn chơi, người chơi, kẻ địch, khu chợ
scripts/
├── main/        # Menu và điều phối màn chơi
├── player/      # Di chuyển, chiến đấu
├── companion/   # Cậu Vàng
├── enemies/     # Côn đồ và trùm
├── systems/     # Âm thanh, tiến trình nhân vật, tiền
├── weapons/
└── world/       # Khu chợ và NPC
assets/    # Hình ảnh, âm thanh, video
docs/      # Hướng dẫn bảo trì
```

## Hạn chế đã biết

- Phần "Dị giới" đã bị gỡ khỏi phạm vi; trong code còn vài hàm trống và hình ảnh của phần này.
- `scripts/main/deskverse_main.gd` đang gánh nhiều việc (giao diện, cửa hàng, đợt tấn công, lưu game) và nên được tách nhỏ.

## Nguồn nhạc

Ba bản nhạc trong `assets/audio/music` lấy từ Pixabay: *Kids Guitar Logo* (Grand_Project), *Game Gaming Music* (HitsLab), *Relaxing Guitar Loop v5* (idoberg).
