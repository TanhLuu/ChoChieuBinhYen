extends SceneTree
## Loads every script and scene. Exits with code 1 if any of them is broken.
## Run: godot --headless --path . --script res://tools/check_project.gd

var _checked := 0
var _failed := 0


func _initialize() -> void:
	_check_folder("res://scripts")
	_check_folder("res://scenes")
	print("Checked %d files, %d broken" % [_checked, _failed])
	quit(1 if _failed > 0 or _checked == 0 else 0)


func _check_folder(path: String) -> void:
	for folder in DirAccess.get_directories_at(path):
		_check_folder(path.path_join(folder))
	for file in DirAccess.get_files_at(path):
		if file.get_extension() in ["gd", "tscn"]:
			_check_file(path.path_join(file))


func _check_file(path: String) -> void:
	_checked += 1
	var resource := load(path)
	var ok := resource != null
	if resource is GDScript:
		ok = resource.can_instantiate()
	elif resource is PackedScene:
		ok = resource.can_instantiate()
	if not ok:
		_failed += 1
		printerr("Broken: " + path)
