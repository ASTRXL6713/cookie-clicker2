extends Control

var cookies = 0
var amountperclick = 1

signal cookies_changed


func _on_cookie_button_down() -> void:
	cookies += amountperclick
	print(cookies)
	emit_signal("cookies_changed", cookies)
