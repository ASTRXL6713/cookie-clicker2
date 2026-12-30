extends PanelContainer

const OFFSET: Vector2 = Vector2.ONE * 12.0
var opacity_tween: Tween = null
var position_tween: Tween = null
var last_position: Vector2 = Vector2.ZERO

@onready var label: RichTextLabel = $RichTextLabel

func set_description(new_text: String) -> void:
	label.text = new_text

@warning_ignore("unused_parameter")
func _process(_delta: float) -> void:
	var mouse_pos = get_global_mouse_position()
	var viewport_size = get_viewport_rect().size
	var tooltip_size = size
	
##default tooltip

	var pos = mouse_pos + OFFSET

	var right_overflow = pos.x + tooltip_size.x > viewport_size.x
	var bottom_overflow = pos.y + tooltip_size.y > viewport_size.y

##right cut off tooltip

	if right_overflow:
		pos.x = mouse_pos.x - tooltip_size.x - OFFSET.x

##bottom cut of tooltip

	if bottom_overflow:
		pos.y = mouse_pos.y - tooltip_size.y - OFFSET.y
## if both are true tooltip goes to top left


	if pos != last_position:
		last_position = pos

		if position_tween:
			position_tween.kill()

## animation when tooltip pos changes
		position_tween = create_tween()
		position_tween.set_trans(Tween.TRANS_CUBIC)
		position_tween.set_ease(Tween.EASE_OUT)
		position_tween.tween_property(self, "global_position", pos, 0.18)

func _ready() -> void:
	hide()

@warning_ignore("unused_parameter")
func _input(event: InputEvent) -> void:
	pass

func toggle(on: bool) -> void:
	if on:
		show()
		modulate.a = 0.0
		tween_opacity(1.0)
	else:
		tween_opacity(0.0)
		await opacity_tween.finished
		hide()

func tween_opacity(to: float) -> Tween:
	if opacity_tween:
		opacity_tween.kill()
	opacity_tween = get_tree().create_tween()
	opacity_tween.tween_property(self, "modulate:a", to, 0.3)
	return opacity_tween
