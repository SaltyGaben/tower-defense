extends CanvasLayer

@onready var cards_container = $HBoxContainer
var upgrade_data = preload("res://data/global_upgrades.gd")
signal upgrade_selected(upgrade_id: String)

func _ready():
	visible = false

func show_cards():
	if(cards_container.get_children()):
		for c in cards_container.get_children():
			c.queue_free()
	
	var upgrades = upgrade_data.get_random_upgrade(PlayerStats.upgrades_to_show)

	for upgrade in upgrades:
		var card = preload("res://UI/card_template.tscn").instantiate()
		card.setup(upgrade.title, upgrade.description, upgrade.id)
		card.card_selected.connect(_on_card_selected)
		cards_container.add_child(card)

	visible = true

func _on_card_selected(upgrade_id: String):
	visible = false
	upgrade_selected.emit(upgrade_id)
