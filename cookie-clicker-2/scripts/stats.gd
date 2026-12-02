extends VBoxContainer

@onready var cookies: Label = $cookies


func _on_main_cookies_changed(amount) -> void:
	cookies.text = str(amount) + " cookies" 
