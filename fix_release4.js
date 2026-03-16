const fs = require('fs');
let t = fs.readFileSync('scripts/main/deskverse_main.gd', 'utf8');

t = t.replace(/\t# Nếu nhả [1qQ] mà chưa từng cuộn chuột thì dùng luôn\r?\n\tif Input\.is_action_just_released\("use_ot_bot"\):\r?\n\t\tif not _chili_scrolled:\r?\n\t\t\t_use_chili\(_chili_types_list\[_current_chili_index\]\)\r?\n\t\t\t_chili_auto_use_timer = 0\.0\r?\n\t\t_chili_scrolled = false\r?\n?/g, '');

t = t.replace(/\t# Nếu nhả F mà chưa từng cuộn chuột thì dùng luôn\r?\n\tif Input\.is_action_just_released\("smoke"\):\r?\n\t\tif not _smoke_scrolled:\r?\n\t\t\t_execute_smoke_action\(_smoke_types_list\[_current_smoke_index\]\)\r?\n\t\t\t_smoke_auto_use_timer = 0\.0\r?\n\t\t_smoke_scrolled = false\r?\n?/g, '');

t = t.replace(/\t# Nếu nhả E mà chưa từng cuộn chuột thì dùng luôn\r?\n\tif Input\.is_action_just_released\("use_meat"\):\r?\n\t\tif not _meat_scrolled:\r?\n\t\t\t_use_meat\(_meat_types_list\[_current_meat_index\]\)\r?\n\t\t\t_meat_auto_use_timer = 0\.0\r?\n\t\t_meat_scrolled = false\r?\n?/g, '');

t = t.replace(/\t# Nếu nhả R mà chưa từng cuộn chuột thì dùng luôn\r?\n\tif Input\.is_action_just_released\("use_veg"\):\r?\n\t\tif not _veggie_scrolled:\r?\n\t\t\t_use_veggie\(_veggie_types_list\[_current_veggie_index\]\)\r?\n\t\t\t_veggie_auto_use_timer = 0\.0\r?\n\t\t_veggie_scrolled = false\r?\n?/g, '');

fs.writeFileSync('scripts/main/deskverse_main.gd', t, 'utf8');
console.log('Final purge done');
