extends Button

const TOOLTIP = preload("res://scenes/tooltip.tscn")

@export_multiline var description: String = ""

var tooltip: PanelContainer

func _ready() -> void:
	tooltip = TOOLTIP.instantiate()
	get_tree().current_scene.add_child.call_deferred(tooltip)
	await get_tree().process_frame

	tooltip.set_description(description)

	mouse_entered.connect(on_mouse_entered)
	mouse_exited.connect(on_mouse_exited)

func on_mouse_entered() -> void:
	tooltip.toggle(true)

func on_mouse_exited() -> void:
	tooltip.toggle(false)
