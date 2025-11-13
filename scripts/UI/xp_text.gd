extends Label

func _ready():
	modulate.a = 1
	create_tween().tween_property(self, "position:y", position.y - 20, 0.8)
	create_tween().tween_property(self, "modulate:a", 0, 0.8)
	await get_tree().create_timer(0.8).timeout
	queue_free()
