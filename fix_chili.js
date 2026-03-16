const fs = require('fs');

function updateFile(filepath) {
    if (!fs.existsSync(filepath)) return;
    let content = fs.readFileSync(filepath, 'utf8');

    // Mảng ớt và index
    if (content.indexOf('_chili_types_list') === -1) {
        content = content.replace('var _settings_popup: Panel = null', 'var _settings_popup: Panel = null\nvar _chili_types_list: Array = ["ot_bot", "ot_kho", "ot_ngam", "ot_hiem"]\nvar _current_chili_index: int = 0\nvar _chili_scrolled: bool = false');
    }

    // Đổi lại hàm _process_chili_hotkeys()
    const oldHotkeysFuncReg = /func _process_chili_hotkeys\(\) -> void:[\s\S]*?func _use_chili\(chili_type: String\)/;
    const newHotkeysFunc = `func _process_chili_hotkeys() -> void:
\tif _bag_open or _butcher_menu_open or _map_select_open or _dino_game_open:
\t\treturn
\t
\t# Nếu thả phím 1 ra, và KHÔNG CÓ thao tác cuộn chuột chọn ớt nào lúc đang giữ, thì dùng ớt
\tif Input.is_action_just_released("use_ot_bot"):
\t\tif not _chili_scrolled:
\t\t\t_use_chili(_chili_types_list[_current_chili_index])
\t\t_chili_scrolled = false

func _use_chili(chili_type: String)`;

    if (oldHotkeysFuncReg.test(content)) {
        content = content.replace(oldHotkeysFuncReg, newHotkeysFunc);
    }

    // Sửa trong _input(event: InputEvent)
    const inputFuncSig = 'func _input(event: InputEvent) -> void:';
    if (content.indexOf(inputFuncSig) !== -1 && content.indexOf('_chili_types_list[_current_chili_index]') === -1) {
        const insertAfter = `\tif !(event is InputEventKey):`;
        content = content.replace(
            inputFuncSig,
            `func _input(event: InputEvent) -> void:
\tif event is InputEventMouseButton and event.pressed:
\t\tif Input.is_key_pressed(KEY_1):
\t\t\tif event.button_index == MOUSE_BUTTON_WHEEL_UP:
\t\t\t\t_current_chili_index = (_current_chili_index - 1 + 4) % 4
\t\t\t\t_show_top_notice("🌶️ Chọn ớt: " + CHILI_DISPLAY_NAME.get(_chili_types_list[_current_chili_index], ""), 1.0)
\t\t\t\t_chili_scrolled = true
\t\t\t\tget_viewport().set_input_as_handled()
\t\t\t\treturn
\t\t\telif event.button_index == MOUSE_BUTTON_WHEEL_DOWN:
\t\t\t\t_current_chili_index = (_current_chili_index + 1) % 4
\t\t\t\t_show_top_notice("🌶️ Chọn ớt: " + CHILI_DISPLAY_NAME.get(_chili_types_list[_current_chili_index], ""), 1.0)
\t\t\t\t_chili_scrolled = true
\t\t\t\tget_viewport().set_input_as_handled()
\t\t\t\treturn`
        );
    }

    // Xóa các hotkeys không dùng nữa nếu có trong comment "_chili_hotkeys: Array"
    // (Ta cấu hình ở script, nên Godot dùng InputMap. Cần xóa sự kiện 2, 3, 4 khỏi _chili_hotkeys)
    const oldHotkeysBinding = `\tvar _chili_hotkeys: Array = [
\t\t["use_ot_bot",  KEY_1],
\t\t["use_ot_kho",  KEY_2],
\t\t["use_ot_ngam", KEY_3],
\t\t["use_ot_hiem", KEY_4],
\t]`;
    const newHotkeysBinding = `\tvar _chili_hotkeys: Array = [
\t\t["use_ot_bot",  KEY_1]
\t]`;
    if (content.indexOf(oldHotkeysBinding) !== -1) {
        content = content.replace(oldHotkeysBinding, newHotkeysBinding);
    }

    fs.writeFileSync(filepath, content, 'utf8');
    console.log('Fixed ' + filepath);
}

updateFile('scripts/main/deskverse_main.gd');
