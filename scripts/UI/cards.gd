extends CanvasLayer

@onready var cards_container = $HBoxContainer

signal upgrade_selected(upgrade_id: String)

func _ready():
	visible = false


var upgrades_data = [
	{ "title": "Faster Projectiles", "description": "Towers shoot 20% faster", "id": "speed" },
	{ "title": "More Damage", "description": "Towers deal +5 damage", "id": "damage" },
	{ "title": "Extra Tower", "description": "You can place one extra tower", "id": "extra_tower" }
]

func show_cards():
	# Clear any existing
	if(cards_container.get_children()):
		for c in cards_container.get_children():
			c.queue_free()

	# Pick 3 random upgrades (later you can pull from a data pool)
	# var choices = upgrades_data.pick_random_n(3)

	for upgrade in upgrades_data:
		var card = preload("res://UI/card_template.tscn").instantiate()
		card.setup(upgrade.title, upgrade.description, upgrade.id)
		card.card_selected.connect(_on_card_selected)
		cards_container.add_child(card)

	visible = true

func _on_card_selected(upgrade_id: String):
	visible = false
	upgrade_selected.emit(upgrade_id)
