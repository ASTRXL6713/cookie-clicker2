extends MarginContainer

@onready var template: Label = $"../../indicators/template"
@onready var big_cookie: TextureButton = $"CenterContainer2/big cookie"
@onready var indicators: Control = $"../../indicators"


func _ready() -> void:
	big_cookie.pivot_offset = big_cookie.size / 2

func _on_big_cookie_button_down() -> void:
	var tween = get_tree().create_tween()
	tween.tween_property(big_cookie, "scale", Vector2(.9, .9), .1)


func _on_big_cookie_button_up() -> void:
	var tween = get_tree().create_tween()
	tween.tween_property(big_cookie, "scale", Vector2(1, 1), .1)


func _on_main_cookie_clicked(amount) -> void:
	var indicator = template.duplicate()
	indicator.text = "+" + str(amount)
	indicator.position = get_global_mouse_position()
	indicator.visible = true
	indicators.add_child(indicator)
	indicator.get_child(0).start()
