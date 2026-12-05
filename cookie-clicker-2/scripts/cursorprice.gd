extends Label

@onready var cookies: Label = $cookies

var cps : int = 0
var price : int = 1
var cursor : int = 1

func _on_cursorupgrade_pressed() -> void:
	if cookies >= price:
		cps += cursor
		cookies -= price
		cookies += cps
		price = int(price * 1.4)
		emit_signal("cookies_changed", cps)
		emit_signal("cps_changed", cps)
