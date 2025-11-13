extends Node

# Example normal upgrade
#{
	#"id": "projectile_speed",
	#"title": "Faster Projectile",
	#"description": "Towers shoot 20% faster"
#},

const normal_upgrades = [
	{
		"id": "projectile_speed",
		"title": "Faster Projectile",
		"description": "Towers shoot 20% faster"
	},
	{
		"id": "damage",
		"title": "More Damage",
		"description": "Towers deal +5 damage"
	},
	{
		"id": "extra_tower",
		"title": "Extra Tower",
		"description": "You can place one extra tower"
	},
	{
		"id": "extra_tower",
		"title": "Extra Tower",
		"description": "You can place one extra tower"
	}
]

const ultimate_upgrades = [
	
]

static func get_random_upgrade():
	return normal_upgrades.pick_random()

static func get_random_ultimate_upgrade():
	return ultimate_upgrades.pick_random()
