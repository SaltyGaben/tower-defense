extends CharacterBody2D

@onready var agent = $NavigationAgent2D
@export var speed: float = 100.0
@export var max_health: float = 20.0

var health: float

signal reached_goal

func _ready():
	health = max_health
	agent.path_desired_distance = 5.0
	agent.target_desired_distance = 5.0
	set_physics_process(true)

func set_target_position(target_position: Vector2):
	agent.target_position = target_position

func _physics_process(_delta):
	if agent.is_navigation_finished():
		reached_goal.emit()
		queue_free()
		return

	var next_position = agent.get_next_path_position()
	var direction = (next_position - global_position).normalized()
	velocity = direction * speed
	move_and_slide()
	
func take_damage(amount: float):
	health -= amount
	if health <= 0:
		die()
		
func die():
	PlayerStats.add_experience(10)
	var xp_text = preload("res://UI/xp_text.tscn").instantiate()
	xp_text.text = "+10 XP"
	get_tree().current_scene.add_child(xp_text)
	xp_text.global_position = global_position
	queue_free()
