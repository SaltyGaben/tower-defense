extends Node2D

@export var ground_layer: TileMapLayer
@export var towers_container: Node2D
@export var tower_scene: PackedScene

var ghost_tower: Node2D
var cell_size: Vector2

func _ready():
	# Determine cell size from the tileset
	cell_size = ground_layer.tile_set.tile_size

	# Create the preview tower
	if tower_scene:
		ghost_tower = tower_scene.instantiate()
		ghost_tower.modulate = Color(1, 1, 1, 0.5)
		ghost_tower.process_mode = Node.PROCESS_MODE_DISABLED  # disable its shooting
		add_child(ghost_tower)

func _process(_delta):
	var mouse_pos = get_global_mouse_position()
	var snapped_pos = get_snapped_position(mouse_pos)
	ghost_tower.global_position = snapped_pos

	if is_valid_placement(mouse_pos):
		ghost_tower.modulate = Color(0, 1, 0, 0.5) # green
	else:
		ghost_tower.modulate = Color(1, 0, 0, 0.5) # red

func _input(event):
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		var mouse_pos = get_global_mouse_position()
		if is_valid_placement(mouse_pos):
			place_tower(get_snapped_position(mouse_pos))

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
	return ground_layer.get_cell_source_id(cell) != -1  # -1 means empty tile
