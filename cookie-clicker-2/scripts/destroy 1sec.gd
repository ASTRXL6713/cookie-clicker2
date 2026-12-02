extends Label

func _on_destroytimer_timeout() -> void:
	queue_free()
