extends CanvasLayer

@onready var health_label = $HealthLabel
@onready var level_label = $XPLabel
@onready var xp_bar = $XPBar
@onready var cards_ui = $Cards

func _ready():
	PlayerStats.connect("experience_changed", on_experience_changed)
	PlayerStats.connect("level_up", on_level_up)
	cards_ui.upgrade_selected.connect(_on_upgrade_selected)
	on_experience_changed(PlayerStats.experience, PlayerStats.experience_to_next)
	on_level_up(PlayerStats.level)

func set_health(value: int):
	health_label.text = "Health: %d" % value
	
func on_experience_changed(current: float, max_value: float):
	xp_bar.max_value = max_value
	xp_bar.value = current

func on_level_up(level: int):
	level_label.text = "Level: %d" % level
	if (level > 1):
		get_tree().paused = true
		print("level up")
		cards_ui.show_cards()
		

func _on_upgrade_selected(upgrade_id: String):
	print("Upgrade chosen:", upgrade_id)
	get_tree().paused = false
	# Later you’ll apply this upgrade here (e.g. modify PlayerStats or tower stats)
