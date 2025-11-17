extends Node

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
		"id": "extra_projectile",
		"title": "Extra projectile",
		"description": "Towers shoot one extra projectile"
	}
]

static func get_random_upgrade(amount: int):
	var list := normal_upgrades.duplicate()
	list.shuffle()
	amount = min(amount, list.size())
	return list.slice(0, amount)
