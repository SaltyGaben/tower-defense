extends Area2D

@export var speed: float = 300.0
@export var damage: int = 10

var target: Node = null
var direction: Vector2 = Vector2.ZERO

func _ready():
	body_entered.connect(_on_body_entered)

func _process(delta):
	global_position += direction * speed * delta

	if not get_viewport_rect().has_point(global_position):
		queue_free()

func _on_body_entered(body):
	if body.is_in_group("enemies"):
		if body.has_method("take_damage"):
			body.take_damage(damage)
		queue_free()
