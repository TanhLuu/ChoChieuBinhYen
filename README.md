# Chợ Chiều Bình Yên

> Game hành động top-down 2D  xây dựng bằng **Godot 4.6** và **GDScript**

Deskverse là tựa game hành động nhịp nhanh mang màu sắc roguelite nhẹ, lấy bối cảnh **Chợ Chiều**  một khu chợ nhỏ từng yên ổn, nơi người dân chỉ mong bán hết gánh hàng trước khi trời tối. Nhưng sự bình yên đó bị xé nát khi các băng đảng kéo tới quấy rối, đập phá, cướp bóc và biến khu chợ thành chiến trường của tiền bẩn, bạo lực và nỗi sợ.

Người chơi vào vai **Anh**  một thanh niên của khu chợ, cầm theo **điếu cày**, **phóng lợn** và sát cánh cùng **Cậu Vàng**. Sau khi chứng kiến khu chợ bị chà đạp, Anh không chọn bỏ chạy. Anh đứng lên đánh trả, bảo vệ những con người đã sống nhờ khu chợ này, truy đuổi các thế lực đứng sau mọi cuộc tàn phá và từng bước đòi lại công bằng từ cả bọn côn đồ ngoài đời lẫn những thực thể tràn ra từ **Địa bàn băng đảng**.

 **Xem cốt truyện đầy đủ:** [STORY.md](STORY.md)

---

## Mục lục

1. [Điểm nổi bật](#1-điểm-nổi-bật)
2. [Điều khiển](#2-điều-khiển)
3. [Cậu Vàng  Đồng hành và Kỹ năng](#3-cậu-vàng--đồng-hành-và-kỹ-năng)
4. [Cấu trúc thế giới](#4-cấu-trúc-thế-giới)
5. [8 Bản đồ Địa bàn băng đảng](#5-8-bản-đồ-dị-giới)
6. [Hệ thống chiến đấu](#6-hệ-thống-chiến-đấu)
7. [Tiến trình nhân vật](#7-tiến-trình-nhân-vật)
8. [Trang bị và chỉ số](#8-trang-bị-và-chỉ-số)
9. [Kinh tế và cửa hàng](#9-kinh-tế-và-cửa-hàng)
10. [Hệ thống nâng cấp ngẫu nhiên](#10-hệ-thống-nâng-cấp-ngẫu-nhiên)
11. [Minigame Dino](#11-minigame-dino)
12. [Save / Load](#12-save--load)
13. [Giao diện và HUD](#13-giao-diện-và-hud)
14. [Cấu trúc dự án](#14-cấu-trúc-dự-án)
15. [Chạy dự án](#15-chạy-dự-án)
16. [Định hướng mở rộng](#16-định-hướng-mở-rộng)

---

## 1. Điểm nổi bật

| Tính năng | Mô tả |
|---|---|
| **Vòng lặp rõ ràng** | Chuẩn bị Hub  Chiến đấu Địa bàn băng đảng  Nâng cấp  Thử map khó hơn |
| **8 bản đồ Địa bàn băng đảng** | Mỗi map có theme, quái, boss và bố cục hoàn toàn riêng |
| **Combat đa lớp** | Chém cận chiến + phóng lợn tầm xa + thuốc lào AoE + né lăn |
| **Cậu Vàng** | Đồng hành AI có 4 skill riêng, bao gồm kỹ năng chủ động điều khiển bằng phím Z |
| **Tiến trình dài hơi** | Level 130, 6 loại gear nâng cấp từng bậc, mastery vũ khí |
| **Kinh tế thực** | Tiền tệ thống nhất, mua/bán/nâng cấp tại Hub, farm drop từ quái |
| **Save/Load đầy đủ** | Autosave, save thủ công, tiếp tục đúng vị trí từ menu |
| **Ngôn ngữ** | Hoàn toàn tiếng Việt  từ UI, HUD đến tên map và hội thoại NPC |

---

## 2. Điều khiển

### Di chuyển và chiến đấu

| Phím | Hành động |
|---|---|
| `W / A / S / D` | Di chuyển 8 hướng |
| `Chuột trái` | Chém cận chiến (vùng tròn phía trước nhân vật) |
| `Chuột phải` | Phóng lợn tầm xa  tốn thể lực |
| `Giữ Q/E/R/F + Cuộn Chuột` | Chọn vật phẩm: `Q` (Ớt), `E` (Thịt), `R` (Rau), `F` (Thuốc lào) |
| `Space` | Né/lăn  miễn phí thoát đòn, bất khả xâm phạm trong thời gian ngắn |
| `Z` | **Cậu Vàng tổng tấn công**  Thunder Bark (vòng ánh vàng, hồi chiêu 7s) |

### Tương tác và hệ thống

| Phím | Hành động |
|---|---|
| `E` | Tương tác NPC / Mở cổng chọn map Địa bàn băng đảng |
| `R` | Rút khỏi Địa bàn băng đảng  quay về Hub ngay lập tức |
| `Tab` | Mở/đóng ba lô (xem trang bị và chỉ số) |

---

## 3. Cậu Vàng  Đồng hành và Kỹ năng

Cậu Vàng là đồng hành AI đi theo player xuyên suốt cả Hub lẫn Địa bàn băng đảng. Tự lựa chọn skill phù hợp theo tình huống, không cần quản lý thủ công  ngoại trừ một kỹ năng đặc biệt kích hoạt bằng phím **Z**.

### Kỹ năng tự động

| Skill | Chu kỳ | Mô tả |
|---|---|---|
| **Bark Stun** | ~3 giây | Sủa choáng địch gần nhất trong tầm 140px |
| **Cắn (Bite)** | ~2.4 giây | Lao cắn địch trong tầm 165px, gây sát thương và choáng ngắn |
| **Tru hỗ trợ** | Khi cần | Khi HP player < 75% hoặc stamina < 65%: hồi máu + hồi thể lực + choáng nhẹ AoE |

### Kỹ năng chủ động  Thunder Bark `[Z]`

Nhấn **Z** để Cậu Vàng phát ra vòng sóng năng lượng ánh vàng lan rộng từ vị trí hiện tại:

- **Bán kính tối đa:** 260px
- **Tốc độ mở rộng:** 340px/giây (~0.76 giây để đầy)
- **Sát thương:** `bite_damage  1.4` + choáng 1.2 giây cho mỗi địch bị chạm *(một lần mỗi địch)*
- **Hồi chiêu:** 7 giây
- **Hiệu ứng hình ảnh:** Hai lớp Polygon2D lan ra và mờ dần (glow disk + ring annulus màu vàng)
- **Khi cooldown:** HUD hiển thị thời gian hồi chiêu còn lại

---

## 4. Cấu trúc thế giới

### Hub  Chợ Chiều

Khu an toàn trung tâm. Bắt đầu ở đây và quay về sau mỗi lần rút khỏi Địa bàn băng đảng.

**Hoạt động tại Hub:**
- Tương tác NPC nhận hội thoại theo ngữ cảnh (level, tiền, tiến trình)
- Mua bán vật phẩm và trang bị tại các quầy
- Nâng cấp trang bị (xác suất thành công/thất bại)
- Chọn cổng vào bản đồ Địa bàn băng đảng
- Chơi minigame Dino ở tạp hóa

**NPC tại Hub:**

| NPC | Quầy | Bán gì |
|---|---|---|
| **Bảy Lé** | Sạp thịt | Thịt các loại, hội thoại theo tiến trình |
| **Chị Hai Rau** | Sạp rau | Rau, ớt  mode phản ứng khác nhau |
| **Thím Sáu** | Quán trà | Trà và thuốc lào các loại |
| **Chú Ba Tạp** | Tiệm tạp hóa | Gear, nâng cấp, bán lại, Dino minigame |

### Địa bàn băng đảng  Vùng chiến đấu

5 vùng có:
- Bố cục procedural với nhiều zone riêng biệt
- Quần thể quái và boss đặc trưng
- Prop tòa nhà SVG theo theme từng map
- Độ nguy hiểm tăng theo tier map và khoảng cách spawn

**Rủi ro chết trong Địa bàn băng đảng:** Mất tiền theo tỉ lệ  giảm bằng cách nâng Ba lô.

---

## 5. 5 Bản đồ Địa bàn băng đảng

| Map | ID kỹ thuật | Chủ đề | Độ khó |
|---|---|---|---|
| **Khu tự trị** | `khu_tu_tri` | Hẻm do băng đảng tự quản, quán xá dày đặc, đàn em canh ngõ |  |
| **Kho Hàng** | `kho_hang` | Kho công nghiệp bỏ hoang, không gian méo |  |
| **Sòng Bài** | `song_bai` | Cờ bạc ngầm, xác suất hỗn loạn |  |
| **Bến Cảng Đen** | `ben_cang_den` | Cảng đêm, hải tặc biến dạng |  |
| **Phố Bảo Kê** | `pho_bao_ke` | Chung cư nát, băng nhóm địa bàn |  |

 Xem nguồn gốc và bí ẩn từng vùng trong [STORY.md](STORY.md).

---

## 6. Hệ thống chiến đấu

### Người chơi

**Chém cận chiến**
- Đánh theo vùng tròn bán kính ~60px phía trước
- Không tốn stamina, nhịp độ nhanh
- Sát thương scale theo cấp Dao phay và Mastery

**Phóng lợn (tầm xa)**
- Bắn theo hướng chuột, tốc độ cao
- **Tốn stamina** mỗi viên  không spam liên tục
- Sát thương cao hơn chém, gây knockback nhẹ

**Thuốc lào**
- AoE xung quanh player
- Gây choáng + buff tùy loại thuốc
- Cấp Điếu cày cao  radius và thời gian hiệu ứng lớn hơn

**Né/lăn**
- Dash ngắn theo hướng di chuyển
- Không tốn stamina, có thể né xuyên đòn

### Enemy

- **Quái thường:** Sát thương tiếp xúc `01 HP/đòn`  thấp nhưng dồn dập
- Có skill riêng theo map (poison, rush, pack...)
- Tự đẩy nhau ra khi tập trung quá đông (separation force  tránh stacking)

### Boss

- **Sát thương tiếp xúc:** `510 HP/đòn` theo loại boss
- Giữ khoảng cách tối thiểu 42px  không dính vào player
- Có skill đặc biệt riêng theo map (poison, phase attack...)
- HP cao, scale theo tier map

---

## 7. Tiến trình nhân vật

| Chỉ số | Chi tiết |
|---|---|
| **Cấp độ** | Lv 1  Lv 30 |
| **EXP** | Nhận khi hạ quái/boss, scale theo tier map |
| **Mastery vũ khí** | Tăng theo số lần sử dụng kỹ năng |
| **Lực chiến** | Tổng hợp từ cấp + trang bị + buff tạm thời, hiển thị  trên HUD |

---

## 8. Trang bị và chỉ số

| Trang bị | Cấp | Tác động |
|---|---|---|
| **Dao phay** | Lv 1  10 | Tăng sát thương chém cận chiến |
| **Phóng lợn** | Lv 1  10 | Tăng sát thương + tốc độ đạn |
| **Giáp** | Lv 0  3 | Giảm % sát thương nhận vào |
| **Mũ** | Lv 0  3 | Tăng kháng choáng (giảm thời gian bị stun) |
| **Điếu cày** | Lv 1  5 | Tăng radius và hiệu lực thuốc lào |
| **Ba lô** | Lv 1  3 | Giảm tỉ lệ mất tiền khi chết trong Địa bàn băng đảng |

**Chiến lược đầu tư:**
- Nâng **Giáp/Mũ** trước để bảo đảm sống sót
- **Ba lô** là đầu tư dài hạn bảo vệ kinh tế
- Cấp gear càng cao  phí nâng cấp tăng hàm mũ + tỉ lệ thành công giảm

---

## 9. Kinh tế và cửa hàng

### Tiền tệ: `k`

| Nguồn thu | Nguồn chi |
|---|---|
| Drop từ quái/boss | Mua đồ tại Hub |
| Bán trang bị dư | Phí nâng cấp |
| Thưởng minigame Dino | *(thất bại nâng cấp mất phí)* |

**Rủi ro:** Chết trong Địa bàn băng đảng  mất tiền theo % (giảm bằng Ba lô)

### Các quầy tại Hub

| Quầy | Hàng hóa | Ghi chú |
|---|---|---|
| Sạp thịt | Thịt, protein | Hội thoại tùy tiến trình |
| Sạp rau | Rau, ớt | Mode phản ứng theo thời điểm |
| Quán trà | Trà, thuốc lào | Thuốc khác nhau = buff khác nhau |
| Tạp hóa | Gear, nâng cấp, bán lại, Dino | Quan trọng nhất Hub |

---

## 10. Hệ thống nâng cấp ngẫu nhiên

```
1. Chọn trang bị muốn nâng cấp tại tạp hóa
2. Xác nhận trả phí
3. Roll xác suất:
    Thành công  Tăng cấp trang bị
    Thất bại   Giữ cấp, mất phí
```

**Tỉ lệ xấp xỉ:**

| Cấp hiện tại | Tỉ lệ thành công |
|---|---|
| Lv 1  2 | ~90% |
| Lv 3  4 | ~70% |
| Lv 5  6 | ~55% |
| Lv 7  8 | ~40% |
| Lv 9  10 | ~25% |

---

## 11. Minigame Dino

Mở tại tiệm tạp hóa  trò chơi khủng long né vật cản.

| Phím | Hành động |
|---|---|
| `Space` | Bắt đầu / Nhảy |
| *Va chạm vật cản* | Kết thúc lượt |

- Tốc độ game tăng dần theo điểm
- Phần thưởng: **tiền + EXP** tỉ lệ với điểm đạt được

---

## 12. Save / Load

**File lưu:** `user://deskverse_save.json`

### Autosave
- Theo chu kỳ định kỳ trong gameplay
- Khi chuyển đổi Hub  Địa bàn băng đảng
- Khi thoát game hoặc về menu
- Khi có thay đổi tiến trình quan trọng

### Save thủ công
- Nút ` Save Game` ở góc trên màn hình gameplay

### Menu chính

| Tùy chọn | Hành động |
|---|---|
| `Bắt đầu (Save)` | Tải file save, tiếp tục đúng vị trí và tiến trình |
| `Game mới` | Xóa save, bắt đầu lại từ đầu |
| `Thoát` | Đóng game |

**Dữ liệu lưu gồm:** vị trí player, HP, stamina, tiền, cấp độ, tất cả trang bị và mastery, tiến trình toàn bộ.

---

## 13. Giao diện và HUD

### HUD gameplay (góc trên trái)

- Tên map hiện tại
- Level nhân vật (`Lv`)
- Thanh HP và Stamina
- Số tiền (`k`)
- Lực chiến tổng (``)
- Tooltip icon khi hover chuột

### Nút nhanh
- ` Save Game`  lưu ngay
- ` Về Menu`  thoát về menu (tự lưu trước)

### Hint bar

**Ở Hub:**
```
 [E] tương tác/map    TAB [BA LÔ]    [Z] Cậu Vàng    Giữ [Q/E/R/F] + Lăn chuột: Chọn đồ
```

**Trong Địa bàn băng đảng:**
```
 [R] ra ngoài    TAB [BA LÔ]    [Z] Cậu Vàng    Giữ [Q/E/R/F] + Lăn chuột: Chọn đồ
```

### Start Menu

- Các nút: `Bắt đầu`, `Game mới`, `Thoát`
- Popup **Giới thiệu**  mô tả tổng quan game và thế giới quan
- Popup **Hướng dẫn**  điều khiển đầy đủ bao gồm Z/skill Cậu Vàng + tips chiến đấu
- Nhạc nền menu được tổng hợp thủ tục, không cần file audio ngoài

---

## 14. Cấu trúc dự án

```
PheJourney/
 assets/
    art/
        player_anh.svg              # Sprite chính (street style, điếu cày)
        player_frames/              # 12 frame animation player
        world/props/                # 8 SVG building prop theo từng map
        npc/                        # SVG NPC và enemy các loại
 scenes/
    main/
       DeskverseMain.tscn          # Scene gameplay chính
       StartMenu.tscn             # Menu mở game
    world/
       HubWorld.tscn              # Thế giới Hub
       DarkWorld.tscn             # Khung Địa bàn băng đảng
    player/DeskversePlayer.tscn    # Nhân vật chính
    companion/CauVangCompanion.tscn
    enemies/
       GangEnemy.tscn             # Quái thường
       BossEnemy.tscn             # Boss
    weapons/SpearProjectile.tscn   # Đạn phóng lợn
 scripts/
    main/
       deskverse_main.gd    # Điều phối gameplay / UI / save (~2200 dòng)
       start_menu.gd       # Logic menu, GUIDE_TEXT, INTRO_TEXT, BGM
    world/
       dark_world.gd        # 8 map: data, spawn, procedural draw, props (~1313 dòng)
       hub_world.gd         # Hub logic, NPC trigger
    player/
       deskverse_player.gd  # Di chuyển, combat, stats
    companion/
       cau_vang_companion.gd  # AI + 4 skill + Thunder Bark ring (~200 dòng)
    enemies/
       gang_enemy.gd        # AI enemy/boss, damage, separation (~327 dòng)
       boss_enemy.gd        # Override visual/behavior boss
    weapons/
       spear_projectile.gd  # Vật lý đạn
    systems/
        progression_system.gd  # Level, gear, mastery, EXP
        run_manager.gd         # Tiền, run state, chuyển world
 README.md                      # Tài liệu này
 STORY.md                       # Cốt truyện và thế giới quan đầy đủ
```

### Script cốt lõi

| Script | ~Dòng | Vai trò chính |
|---|---|---|
| `deskverse_main.gd` | 2200 | Tổng hành dinh  điều phối mọi hệ thống |
| `dark_world.gd` | 1313 | Data + procedural drawing 8 map Địa bàn băng đảng |
| `gang_enemy.gd` | 327 | AI enemy: combat, boss, separation, damage |
| `cau_vang_companion.gd` | 200 | AI đồng hành + 4 skill + Thunder Bark ring |

---

## 15. Chạy dự án

**Yêu cầu:** [Godot Engine 4.6](https://godotengine.org/)

**Cách khởi chạy:**
1. Mở Godot Editor
2. Import project từ thư mục `PheJourney/`
3. Nhấn **F5** hoặc `Run Project`  vào Start Menu
4. Chọn `Game mới` để bắt đầu từ đầu, hoặc `Bắt đầu` nếu đã có save

**Đường dẫn save file:**
- Windows: `%APPDATA%\Godot\app_userdata\PheJourney\deskverse_save.json`
- Linux: `~/.local/share/godot/app_userdata/PheJourney/deskverse_save.json`

---

## 16. Định hướng mở rộng

| Tính năng | Mô tả |
|---|---|
| Nhiệm vụ hàng ngày Hub | Quest theo ngày từ các NPC, thưởng tiền/EXP đặc biệt |
| Phase boss rõ ràng | Boss đổi pattern theo ngưỡng HP (50%, 25%) |
| Bảng thành tích | Thống kê theo map/tier/số kill/thời gian |
| SFX + nhạc nền map | Mỗi Địa bàn băng đảng có âm thanh khác biệt để tăng immersion |
| Boss cuối — Địa bàn băng đảng thứ 9 | Phản chiếu Chợ Chiều trong Địa bàn băng đảng *(xem STORY.md)* |
| Thunder Bark nâng cấp | Tăng bán kính/damage theo số lần đã dùng |
| Coop local 2P | Player 2 điều khiển Cậu Vàng trực tiếp |

---

## 17. Cheat Codes

Các tổ hợp phím cheat chỉ hoạt động trong gameplay (không phải menu).
God Mode tắt khi khởi động lại game.

| Tổ hợp phím | Chức năng |
|---|---|
| `Ctrl + M` | 💰 Nhận thêm **+5000k** tiền ngay lập tức |
| `Ctrl + H` | ❤️ Hồi đầy **100% HP** và **100% Thể lực** |
| `Ctrl + G` | 🛡️ Bật/tắt **God Mode** — khi bật, HP và thể lực luôn ở mức tối đa, không thể chết |
| `Ctrl + L` | 🌟 Nâng cấp nhân vật lên **Lv.30** ngay lập tức |
| `Ctrl + E` | 📈 Nhận **+500 EXP** (có thể lên cấp liên tiếp nếu đủ ngưỡng) |
| `Ctrl + U` | ⚔️ Max toàn bộ gear: Dao phay Lv.10, Phóng lợn Lv.10, Giáp Lv.3, Mũ Lv.3, Điếu cày Lv.5, Ba lô Lv.3 |
| `Ctrl + K` | 💀 **Tiêu diệt tức thì** toàn bộ quái và boss trên màn hình |
| `Ctrl + J` | ⚡ Reset toàn bộ **cooldown Cậu Vàng** về 0 (bark, cắn, tru, Thunder Bark) |

> Tất cả cheat được đăng ký qua `InputMap` tại runtime trong `_register_extra_input_actions()` — không ảnh hưởng đến `project.godot`.

---

*Phiên bản: `0.8-dev` | Engine: Godot 4.6 | Ngôn ngữ: GDScript | Cập nhật: 03/2026*
*Made by : TanhLu*


