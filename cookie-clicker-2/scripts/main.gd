extends Control

const save_path = "user://userdata.save"


var cookies = 0
var amountperclick = 1

signal cookies_changed
signal cookie_clicked

func _ready() -> void:
	load_data()
	emit_signal("cookies_changed", cookies)

func save_data():
	var data = {
		"cookies": cookies
	}
	var file = FileAccess.open(save_path, FileAccess.WRITE)
	file.store_var(data)
	file.close()
func load_data():
	if FileAccess.file_exists(save_path):
		var file = FileAccess.open(save_path, FileAccess.READ)
		var data = file.get_var()
		file.close()
		if typeof(data) == TYPE_DICTIONARY:
			cookies = data.get("cookies", 0)
	else:
		save_data()

func _on_cookie_button_down() -> void:
	cookies += amountperclick
	emit_signal("cookies_changed", cookies)
	emit_signal("cookie_clicked", amountperclick)
	save_data()
