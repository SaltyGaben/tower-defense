extends Area2D

@onready var shoot_timer = $ShootTimer

@export var shooting_range: float = 300.0
@export var damage: float = 1.0
@export var fire_rate: float = 1.0
@export var projectile_scene: PackedScene

var enemies_in_range: Array = []
var target: Node2D = null

func _ready():
	var shape = $CollisionShape2D.shape
	if shape is CircleShape2D:
		shape.radius = shooting_range
	
	shoot_timer.wait_time = fire_rate
	shoot_timer.timeout.connect(_on_shoot_timer_timeout)
	
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)

func _on_body_entered(body):
	if body.is_in_group("enemies"):
		enemies_in_range.append(body)
		_update_target()

func _on_body_exited(body):
	if body.is_in_group("enemies"):
		enemies_in_range.erase(body)
		if body == target:
			target = null
			_update_target()
		
func _update_target():
	enemies_in_range = enemies_in_range.filter(func(e): return e != null and e.is_inside_tree())

	if enemies_in_range.is_empty():
		target = null
		return

	target = enemies_in_range[0]

func _on_shoot_timer_timeout():
	if target and target.is_inside_tree():
		_shoot(target)
	else:
		_update_target()

func _shoot(enemy: Node2D):
	if not projectile_scene:
		return
	var projectile = projectile_scene.instantiate()
	get_tree().current_scene.add_child(projectile)
	projectile.global_position = global_position
	
	projectile.direction = (enemy.global_position - global_position).normalized()
	projectile.rotation = projectile.direction.angle()
