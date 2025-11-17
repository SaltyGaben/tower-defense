extends Node2D

@export var ground_layer: TileMapLayer
@export var towers_container: Node2D
@export var tower_scene: PackedScene

var ghost_tower: Node2D
var cell_size: Vector2
var placement_active = true

func _ready():
	PlayerStats.tower_slots_changed.connect(_on_tower_slots_changed)
	if(PlayerStats.tower_slots > PlayerStats.towers_placed):
		cell_size = ground_layer.tile_set.tile_size

		if tower_scene:
			ghost_tower = tower_scene.instantiate()
			ghost_tower.modulate = Color(1, 1, 1, 0.5)
			ghost_tower.process_mode = Node.PROCESS_MODE_DISABLED
			add_child(ghost_tower)
			
func _on_tower_slots_changed(new_value):
	if PlayerStats.towers_placed < new_value:
		start_placement()
		
func start_placement():
	placement_active = true
	cell_size = ground_layer.tile_set.tile_size

	ghost_tower = tower_scene.instantiate()
	ghost_tower.modulate = Color(1, 1, 1, 0.5)
	ghost_tower.process_mode = Node.PROCESS_MODE_DISABLED
	add_child(ghost_tower)

func _process(_delta):
	if not placement_active:
		return
		
	var mouse_pos = get_global_mouse_position()
	var snapped_pos = get_snapped_position(mouse_pos)
	ghost_tower.global_position = snapped_pos

	if is_valid_placement(mouse_pos):
		ghost_tower.modulate = Color(0, 1, 0, 0.5)
	else:
		ghost_tower.modulate = Color(1, 0, 0, 0.5)

func _input(event):
	if not placement_active:
		return
		
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		var mouse_pos = get_global_mouse_position()
		if is_valid_placement(mouse_pos):
			place_tower(get_snapped_position(mouse_pos))
			PlayerStats.tower_placed(1)
			end_placement()

func end_placement():
	placement_active = false

	if ghost_tower and ghost_tower.is_inside_tree():
		ghost_tower.queue_free()
		ghost_tower = null
	
func place_tower(pos: Vector2):
	var tower = tower_scene.instantiate()
	tower.global_position = pos
	towers_container.add_child(tower)

func get_snapped_position(world_pos: Vector2) -> Vector2:
	var cell = Vector2i(
		floor(world_pos.x / cell_size.x),
		floor(world_pos.y / cell_size.y)
	)
	return (Vector2(cell) * cell_size) + cell_size / 2

func is_valid_placement(world_pos: Vector2) -> bool:
	var cell = Vector2i(
		floor(world_pos.x / cell_size.x),
		floor(world_pos.y / cell_size.y)
	)
	return ground_layer.get_cell_source_id(cell) != -1
