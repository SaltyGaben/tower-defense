extends Node2D

@onready var spawn_marker = $StartPosition
@onready var goal_marker = $EndPosition
@onready var spawn_timer = $SpawnTimer
@onready var enemies_container = $Enemies
@onready var hud = $HUD

@export var enemy_scene: PackedScene
@export var spawn_interval: float = 1.0
@export var enemy_spawn_amount: int = 5
@export var starting_health: int = 10

var health: int
var experience: int = 0
var enemies_spawned: int = 0

func _ready():
	health = starting_health
	hud.set_health(health)
	
	spawn_timer.wait_time = spawn_interval
	spawn_timer.timeout.connect(_on_spawn_timer_timeout)
	spawn_timer.start()

func _on_spawn_timer_timeout():
	if enemies_spawned < enemy_spawn_amount: 
		var enemy = enemy_scene.instantiate()
		enemies_container.add_child(enemy)
		enemy.global_position = spawn_marker.global_position
		enemy.set_target_position(goal_marker.global_position)
		enemy.reached_goal.connect(_on_enemy_reached_goal)
		enemy.add_to_group("enemies")
		
		enemies_spawned += 1
		
func _on_enemy_reached_goal():
	health -= 1
	hud.set_health(health)
	if health <= 0:
		_on_player_defeated()

func _on_player_defeated():
	get_tree().paused = true
	print("Game Over!")
