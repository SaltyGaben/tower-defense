extends Node

@export var max_level: int = 100
var level: int = 1
var experience: float = 0
var experience_to_next: float = 15
var tower_slots = 1
var towers_placed = 0
var upgrades_to_show = 3

signal level_up(level: int)
signal experience_changed(current: float, max: float)
signal tower_slots_changed(new_value)

func add_experience(amount: float):
	experience += amount
	if experience >= experience_to_next:
		experience -= experience_to_next
		level += 1
		experience_to_next *= 1.25
		emit_signal("level_up", level)
		tower_slots += 1
	emit_signal("experience_changed", experience, experience_to_next)

func tower_placed(amount: int):
	towers_placed += amount

func add_tower_slot():
	tower_slots += 1
	emit_signal("tower_slots_changed", tower_slots)
