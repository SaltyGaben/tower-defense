extends Node

var tower_modifiers = {
	"damage": 0,
	"fire_rate_mult": 1.0,
	"projectiles": 1
}

var player_modifiers = {
	"extra_tower_slots": 0
}

func apply_upgrade(id: String):
	match id:
		"damage":
			tower_modifiers.damage += 5
			_apply_to_existing_towers("damage")

		"projectile_speed":
			tower_modifiers.fire_rate_mult *= 0.8
			_apply_to_existing_towers("fire_rate")

		"extra_projectile":
			tower_modifiers.projectiles += 1
			_apply_to_existing_towers("extra_projectile")

		"extra_tower":
			player_modifiers.extra_tower_slots += 1
			PlayerStats.add_tower_slot()

func register_tower(tower):
	tower.damage += tower_modifiers.damage
	tower.fire_rate *= tower_modifiers.fire_rate_mult
	tower.projectiles = tower_modifiers.projectiles


func _apply_to_existing_towers(attr: String):
	for tower in get_tree().get_nodes_in_group("towers"):
		match attr:
			"damage":
				tower.damage = tower.damage + tower_modifiers.damage

			"fire_rate":
				tower.fire_rate = tower.fire_rate * tower_modifiers.fire_rate_mult
				tower.update_fire_rate()

			"extra_projectile":
				tower.projectiles = tower_modifiers.projectiles
