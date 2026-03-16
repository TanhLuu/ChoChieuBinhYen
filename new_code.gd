
func _redesign_dark_map_panel() -> void:
if dark_map_select_panel == null: return

for child in dark_map_select_panel.get_children():
if child is Panel and child.name not in ["DarkMapList"]:
child.queue_free()
elif child is Label and child != dark_map_info_label:
child.queue_free()

dark_map_select_panel.self_modulate = Color(1,1,1,1)

var style = StyleBoxFlat.new()
style.bg_color = Color(0.05, 0.08, 0.12, 0.95)
style.border_width_left = 3
style.border_width_top = 3
style.border_width_right = 3
style.border_width_bottom = 3
style.border_color = Color(0.2, 0.5, 0.8, 0.6)
style.corner_radius_top_left = 12
style.corner_radius_top_right = 12
style.corner_radius_bottom_left = 12
style.corner_radius_bottom_right = 12
if dark_map_select_panel.has_theme_stylebox_override("panel"):
dark_map_select_panel.add_theme_stylebox_override("panel", style)
else:
dark_map_select_panel.add_theme_stylebox_override("panel", style)

var header = Label.new()
header.text = "CHỌN KHU VỰC ĐỘT NHẬP"
header.add_theme_font_size_override("font_size", 24)
header.add_theme_color_override("font_color", Color(0.4, 0.9, 1.0))
header.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
header.set_anchors_preset(Control.PRESET_TOP_WIDE)
header.offset_top = 20
header.offset_bottom = 60
dark_map_select_panel.add_child(header)

if dark_map_list != null:
dark_map_list.set_anchors_preset(Control.PRESET_LEFT_WIDE)
dark_map_list.offset_left = 30
dark_map_list.offset_top = 80
dark_map_list.offset_right = 430
dark_map_list.offset_bottom = -80

var info_bg = Panel.new()
var info_style = StyleBoxFlat.new()
info_style.bg_color = Color(0.08, 0.12, 0.18, 0.9)
info_style.border_width_left = 1
info_style.border_width_top = 1
info_style.border_width_right = 1
info_style.border_width_bottom = 1
info_style.border_color = Color(0.3, 0.6, 0.9, 0.3)
info_style.corner_radius_top_left = 8
info_style.corner_radius_top_right = 8
info_style.corner_radius_bottom_left = 8
info_style.corner_radius_bottom_right = 8
info_bg.add_theme_stylebox_override("panel", info_style)
info_bg.set_anchors_preset(Control.PRESET_RIGHT_WIDE)
info_bg.offset_left = -540
info_bg.offset_top = 80
info_bg.offset_right = -30
info_bg.offset_bottom = -80
dark_map_select_panel.add_child(info_bg)

if dark_map_info_label != null:
dark_map_info_label.get_parent().remove_child(dark_map_info_label)
info_bg.add_child(dark_map_info_label)
dark_map_info_label.set_anchors_preset(Control.PRESET_FULL_RECT)
dark_map_info_label.offset_left = 20
dark_map_info_label.offset_top = 20
dark_map_info_label.offset_right = -20
dark_map_info_label.offset_bottom = -20
dark_map_info_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
dark_map_info_label.add_theme_font_size_override("font_size", 16)
dark_map_info_label.add_theme_color_override("font_color", Color(0.9, 0.95, 1.0))

if dark_map_enter_button != null:
dark_map_enter_button.set_anchors_preset(Control.PRESET_BOTTOM_RIGHT)
dark_map_enter_button.offset_left = -380
dark_map_enter_button.offset_top = -60
dark_map_enter_button.offset_right = -170
dark_map_enter_button.offset_bottom = -20
dark_map_enter_button.text = "ĐỘT NHẬP"

if dark_map_back_button != null:
dark_map_back_button.set_anchors_preset(Control.PRESET_BOTTOM_RIGHT)
dark_map_back_button.offset_left = -150
dark_map_back_button.offset_top = -60
dark_map_back_button.offset_right = -30
dark_map_back_button.offset_bottom = -20
dark_map_back_button.text = "QUAY LẠI"

