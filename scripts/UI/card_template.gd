extends Control

signal card_selected(upgrade_id: String)

@onready var title_label = $CardTitleLabel
@onready var description_label = $CardDescriptionLabel
@onready var texture_rect = $TextureRect

var upgrade_id: String

func setup(title: String, description: String, id: String) -> void:
	await ready
	title_label.text = title
	description_label.text = description
	upgrade_id = id



func _gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed:
		card_selected.emit(upgrade_id)
