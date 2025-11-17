extends Area2D

@onready var shoot_timer = $ShootTimer

@export var shooting_range: float = 300.0
@export var damage: float = 1.0
@export var fire_rate: float = 1.0
@export var projectiles: int = 1
@export var projectile_scene: PackedScene
@export var projectile_spread_degrees: float = 20.0

var enemies_in_range: Array = []
var target: Node2D = null

func _ready():
	add_to_group("towers")
	UpgradeManager.register_tower(self)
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

	var base_dir: Vector2 = (enemy.global_position - global_position).normalized()
	var base_angle := base_dir.angle()

	if projectiles <= 1:
		_spawn_projectile(base_angle)
		return

	var total_spread = deg_to_rad(projectile_spread_degrees)
	var start_angle = base_angle - total_spread / 2
	var step = total_spread / (projectiles - 1)

	for i in range(projectiles):
		var angle = start_angle + (step * i)
		_spawn_projectile(angle)


func _spawn_projectile(angle: float):
	var projectile = projectile_scene.instantiate()
	get_tree().current_scene.add_child(projectile)

	projectile.global_position = global_position
	
	var dir = Vector2.RIGHT.rotated(angle)
	projectile.direction = dir
	projectile.rotation = angle


func update_fire_rate():
	shoot_timer.wait_time = fire_rate
