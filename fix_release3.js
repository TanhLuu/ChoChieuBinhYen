const fs = require('fs');

let text = fs.readFileSync('scripts/main/deskverse_main.gd', 'utf8');

text = text.replace(/\t#.*?\n\tif Input\.is_action_just_pressed\("use_ot_bot"\):\n\t\t_chili_scrolled = false\n\n\t#.*?\n\tif Input\.is_action_just_released\("use_ot_bot"\):\n\t\tif not _chili_scrolled:\n\t\t\t_use_chili\(_chili_types_list\[_current_chili_index\]\)\n\t\t\t_chili_auto_use_timer = 0\.0\n\t\t_chili_scrolled = false\r?\n?/g, "");

text = text.replace(/\t#.*?\n\tif Input\.is_action_just_pressed\("smoke"\):\n\t\t_smoke_scrolled = false\n\n\t#.*?\n\tif Input\.is_action_just_released\("smoke"\):\n\t\tif not _smoke_scrolled:\n\t\t\t_execute_smoke_action\(_smoke_types_list\[_current_smoke_index\]\)\n\t\t\t_smoke_auto_use_timer = 0\.0\n\t\t_smoke_scrolled = false\r?\n?/g, "");

text = text.replace(/\t#.*?\n\tif Input\.is_action_just_pressed\("use_meat"\):\n\t\t_meat_scrolled = false\n\n\t#.*?\n\tif Input\.is_action_just_released\("use_meat"\):\n\t\tif not _meat_scrolled:\n\t\t\t_use_meat\(_meat_types_list\[_current_meat_index\]\)\n\t\t\t_meat_auto_use_timer = 0\.0\n\t\t_meat_scrolled = false\r?\n?/g, "");

text = text.replace(/\t#.*?\n\tif Input\.is_action_just_pressed\("use_veg"\):\n\t\t_veggie_scrolled = false\n\n\t#.*?\n\tif Input\.is_action_just_released\("use_veg"\):\n\t\tif not _veggie_scrolled:\n\t\t\t_use_veggie\(_veggie_types_list\[_current_veggie_index\]\)\n\t\t\t_veggie_auto_use_timer = 0\.0\n\t\t_veggie_scrolled = false\r?\n?/g, "");

fs.writeFileSync('scripts/main/deskverse_main.gd', text, 'utf8');
