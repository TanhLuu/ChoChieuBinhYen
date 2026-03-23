# Chợ Chiều Bình Yên - Tài liệu kỹ thuật và bàn giao

Tài liệu này phục vụ cho việc hiểu dự án, chạy lại môi trường, bảo trì, và rebuild/export bản game từ mã nguồn hiện có.

## 1. Tổng quan nhanh

- Engine: Godot 4.6
- Ngôn ngữ chính: GDScript
- Main scene hiện tại: `res://scenes/main/StartMenu.tscn`
- Resolution mặc định: `1280x720`
- Autoload: `AudioManager` từ `res://scripts/systems/audio_manager.gd`
- Dự án không dùng addon/plugin ngoài repo

Lưu ý quan trọng:

- Mặc dù `project.godot` có section `[dotnet]`, repo hiện không có mã C#; runtime chính vẫn là GDScript.
- Một số flow liên quan dark map trong `scripts/main/deskverse_main.gd` đang là stub `return`, nên không nên xem repo hiện tại là bản gameplay hoàn chỉnh .

## 2. Trạng thái hiện tại của project

### Những gì đang có thể hiện rõ trong code

- Start menu với:
  - `Tiếp tục` nếu tồn tại save
  - `Trò chơi mới`
  - `Rời phiên chợ`
  - popup `Giới thiệu`
  - popup `Hướng dẫn`
  - bật/tắt nhạc nền menu
- Intro video scene:
  - phát `assets/video/intro_game.ogv` nếu file tồn tại
  - nhấn `Space` để bỏ qua
  - nếu thiếu video, game fallback vào gameplay scene luôn
- Gameplay scene chính: `scenes/main/DeskverseMain.tscn`
- Hub world, hệ thống NPC/chợ, cửa hàng, ba lô, cài đặt, minigame Dino, save/load, audio, companion Cậu Vàng, các event raid trong hub

### Những phần đang chưa hoàn thiện hoặc đang để placeholder

- Dark map selector:
  - `_setup_dark_map_selector()`
  - `_refresh_dark_map_selector()`
  - `_update_dark_map_info()`
  - `_on_dark_map_item_selected()`
  - `_on_dark_map_enter_pressed()`
  - `_on_dark_map_back_pressed()`
  - `_open_dark_map_selector()`
  - `_close_dark_map_selector()`
  - `_start_selected_dark_map()`
- Dark world flow:
  - `_enter_dark_world()`
  - `_spawn_darkworld_enemies()`
- Unlock logic map hiện đang trả thẳng `true`
- Một số UI/helper cho dark world cũng đang để trống

Kết luận: repo hiện phù hợp để bảo trì/phát triển tiếp phần hub và core systems; nếu cần bản build có đầy đủ vòng lặp dark world thì phải hoàn thiện thêm code.

## 3. Yêu cầu môi trường

### Bắt buộc

- Godot Engine 4.6
  - Có thể dùng bản Godot tiêu chuẩn
  - Không bắt buộc bản .NET ở trạng thái hiện tại của repo

### Tùy chọn, chỉ cần khi rebuild asset/tooling

- PowerShell
  - để chạy `build_trees.ps1`
  - để chạy `tools/regen_player.ps1`
- Python 3
  - để chạy `collapse_script.py`
  - để chạy `tools/generate_kho_hang.py`
- Thư viện Python `Pillow`
  - bắt buộc cho `tools/generate_kho_hang.py`
  - cài bằng:

```bash
pip install pillow
```

## 4. Cách mở và chạy project

### Mở project trong Godot

1. Mở Godot 4.6.
2. Chọn `Import`.
3. Trỏ tới file `project.godot` ở thư mục gốc repo.
4. Đợi Godot import/reimport asset.

### Chạy project

1. Mở project trong Godot.
2. Nhấn `F5` hoặc `Run Project`.
3. Game sẽ vào `StartMenu.tscn`.

### Luồng scene hiện tại

- Scene khởi động: `scenes/main/StartMenu.tscn`
- `Trò chơi mới`:
  - xóa save cũ nếu tồn tại
  - vào thẳng `scenes/main/DeskverseMain.tscn`
- `Tiếp tục`:
  - vào thẳng `scenes/main/DeskverseMain.tscn`
  - gameplay scene sẽ tự load save nếu tìm thấy file save

## 5. Cấu trúc quan trọng của repo

```text
project.godot
scenes/
  main/
    StartMenu.tscn
    DeskverseMain.tscn
  world/
    HubWorld.tscn
  player/
    DeskversePlayer.tscn
  companion/
    CauVangCompanion.tscn
  enemies/
    GangEnemy.tscn
    BossEnemy.tscn
  weapons/
    SpearProjectile.tscn
scripts/
  main/
    start_menu.gd
    deskverse_main.gd
  systems/
    audio_manager.gd
    progression_system.gd
    run_manager.gd
  world/
    hub_world.gd
    hub_npc.gd
  player/
    deskverse_player.gd
assets/
  art/
  audio/
  video/
tools/
```

### Script nên đọc đầu tiên

- `scripts/main/start_menu.gd`
  - logic menu, guide popup, menu BGM
- `scripts/main/deskverse_main.gd`
  - file điều phối gameplay lớn nhất
  - chứa HUD, bag, settings, save/load, hub events, market, Dino minigame, nhiều flow game chính
- `scripts/systems/audio_manager.gd`
  - singleton quản lý BGM/SFX
- `scripts/systems/progression_system.gd`
  - level, gear, inventory cơ bản, maps_cleared
- `scripts/systems/run_manager.gd`
  - tiền, world state, mất tiền khi chết
- `scripts/player/deskverse_player.gd`
  - di chuyển, chiến đấu, stamina, dodge, attack, spear

## 6. Điều khiển và usage notes

### Input được khai báo trong `project.godot`

- `W / A / S / D`: di chuyển
- `Chuột trái`: attack
- `Chuột phải`: throw spear
- `Space`: dodge
- `E`: interact
- `R`: return portal
- `Tab`: mở ba lô
- `F`: smoke

### Input được đăng ký runtime trong `deskverse_main.gd`

- `Z`: kỹ năng Cậu Vàng
- Cheat/debug:
  - `Ctrl + M`
  - `Ctrl + H`
  - `Ctrl + G`
  - `Ctrl + L`
  - `Ctrl + U`
  - `Ctrl + K`
  - `Ctrl + J`
  - `Ctrl + E`
- Quick-use item hotkeys:
  - `1`, `2`, `3`, `4`

### Usage notes đáng chú ý

- Nút top action tên là `SaveGameButton` trong scene nhưng khi vào game đang bị đổi vai trò thành nút `Cài đặt`.
- Chức năng lưu game thủ công hiện nằm trong popup cài đặt.
- `DeskverseMain` có `process_mode = always`, nên một số UI/save flow vẫn hoạt động khi pause.
- Intro video là tùy chọn:
  - có file video thì phát
  - thiếu file vẫn vào game bình thường

## 7. Save game

### Vị trí file save

- `user://deskverse_save.json`

Trên Windows, Godot thường map `user://` vào thư mục app data của người dùng.

### Nội dung save chính

- version save
- timestamp
- trạng thái hub raid:
  - `hub_turn_one_completed`
  - `hub_turn_one_wait_elapsed`
  - `hub_turn_two_completed`
  - `hub_turn_two_wait_elapsed`
- `run`
  - money
  - current_world
  - extra_loss_reduction
- `progression`
  - level
  - gear
  - inventory
  - maps_cleared
- `player`
  - position
  - hp
  - stamina
- `companion`
  - position

### Ghi chú bảo trì

- `SAVE_VERSION` hiện là `1`.
- `run_manager.apply_save_data()` hiện ép `current_world` về `hub` nếu save chứa world khác.
- Load hiện luôn quay về hub, nên kể cả sau này thêm dark world thật, cần xem lại logic restore.

## 8. Dependencies tài nguyên trong game

### Audio

- BGM:
  - hub
  - hub_guitar
  - dark
  - khu_tu_tri
  - kho_hang
  - song_bai
  - ben_cang_den
- SFX:
  - attack, dodge, smoke, spear
  - companion SFX
  - enemy/boss SFX

### Video

- `assets/video/intro_game.ogv`
- `assets/video/victory_turn_2..ogv`

### Art

- player art SVG
- hub art SVG/PNG
- darkworld character art SVG
- UI background image

Không thấy dependency tới package manager ngoài Godot import pipeline.

## 9. Rebuild asset và công cụ hỗ trợ

### `build_trees.ps1`

Mục đích:

- generate lại:
  - `assets/art/hub/tree_big.svg`
  - `assets/art/hub/tree_small.svg`

Đặc điểm:

- script dùng grid nội bộ
- output theo path tương đối trong repo

### `collapse_script.py`

Mục đích:

- tạo bản "collapsed" cho một số stall trong hub từ SVG gốc:
  - `stall_meat_collapsed.svg`
  - `stall_veggie_collapsed.svg`
  - `tea_shop_collapsed.svg`

Lưu ý:

- chạy từ root repo để path tương đối đúng

### `tools/generate_kho_hang.py`

Mục đích:

- generate asset khu `kho_hang`
- có tạo sprite PNG và background SVG

Yêu cầu:

- Python
- `Pillow`

Lưu ý:

- script ghi ra `assets/art/darkworld_maps/`
- hiện tại repo không cho thấy flow dark world hoàn chỉnh đang dùng các file này

### `tools/regen_player.ps1`

Mục đích:

- generate lại bộ player SVG


## 10. Export / build bản game

### Thực trạng hiện tại

- Repo hiện không có `export_presets.cfg`
- `.gitignore` đang ignore:
  - `export.cfg`
  - `export_presets.cfg`
- Điều đó có nghĩa là export setting hiện không được version control

### Hệ quả

- Khi clone repo sang máy mới, phải tạo lại preset export trong Godot Editor
- Không thể đảm bảo build output giữa các máy sẽ hoàn toàn đồng nhất nếu không chuẩn hóa preset thủ công

### Cách tạo lại export preset

1. Mở project trong Godot 4.6.
2. Vào `Project > Export`.
3. Thêm platform mục tiêu cần dùng, ví dụ:
   - Windows Desktop
   - Linux/X11
   - Web
4. Cấu hình:
   - executable name
   - icon nếu cần dùng `icon.svg`
   - export path
   - mode `Debug` hoặc `Release`
5. Export thử và test lại:
   - scene khởi động
   - audio
   - intro video
   - save/load
   - UI settings

### Khuyến nghị cho team

- Nếu project còn tiếp tục phát triển, nên bỏ ignore với `export_presets.cfg` hoặc lưu preset chuẩn ở nơi khác trong repo.
- Nên thống nhất ít nhất:
  - target platform chính
  - output folder
  - release/debug convention
  - icon/app name/version

## 11. Các lưu ý bảo trì quan trọng

### 11.1. File lớn và vai trò tập trung

- `scripts/main/deskverse_main.gd` là file điều phối rất lớn và đang gánh nhiều trách nhiệm:
  - save/load
  - HUD
  - settings
  - bag
  - market
  - Dino minigame
  - hub events
  - flow gameplay

Khuyến nghị:

- nếu tiếp tục mở rộng, nên tách dần theo module

### 11.2. Save flow cần đặc biệt cẩn thận khi sửa

- Auto-save hiện chạy mỗi `6` giây
- Rất nhiều hành động gọi `_save_game(false)`
- Khi thay đổi schema save:
  - cập nhật `SAVE_VERSION`
  - thêm fallback an toàn khi load dữ liệu cũ

### 11.3. AudioManager là autoload

- Nếu đổi tên file hoặc path `audio_manager.gd`, phải cập nhật cả `project.godot`
- Menu và gameplay đều phụ thuộc singleton này

### 11.4. Trạng thái hub raid đang được lưu

- Hai wave raid hub có timer và flag riêng
- Việc sửa logic raid cần test:
  - save giữa chừng
  - thoát ra menu
  - load lại

### 11.5. Export settings chưa được quản lý trong repo

- Đây là rủi ro lớn nhất khi bàn giao/build lại trên máy mới

## 12. Known caveats

- `export_presets.cfg` không có trong repo
- `tools/regen_player.ps1` chưa portable vì hard-coded path ngoài repo
- Dark map flow hiện đang stub
- Có file `HanhTrinhPhe.pck` ở root nhưng không thấy code hiện tại tham chiếu tới
  - suy đoán: đây là artifact cũ hoặc file đóng gói từ giai đoạn trước
- Repo hiện không thấy test automation hay CI

## 13. Quy trình đề xuất khi onboard hoặc rebuild

1. Cài Godot 4.6.
2. Import project từ `project.godot`.
3. Chạy thử `F5` để chắc menu/gameplay hub hoạt động.
4. Kiểm tra asset import có lỗi không.
5. Nếu cần rebuild asset:
   - chạy script tương ứng trong repo
   - với `generate_kho_hang.py`, cài `Pillow`
   - với `regen_player.ps1`, sửa path trước
6. Tạo lại export preset trong Godot.
7. Export thử bản debug.
8. Test lại:
   - start menu
   - intro video
   - settings
   - save/load
   - audio
   - hub gameplay

## 14. Danh sách file nên ưu tiên giữ ổn định

- `project.godot`
- `scenes/main/StartMenu.tscn`
- `scenes/main/DeskverseMain.tscn`
- `scripts/main/start_menu.gd`
- `scripts/main/deskverse_main.gd`
- `scripts/systems/audio_manager.gd`
- `scripts/systems/progression_system.gd`
- `scripts/systems/run_manager.gd`

Nếu thay đổi các file này, nên test thủ công tối thiểu toàn bộ flow menu -> gameplay hub -> save/load.
