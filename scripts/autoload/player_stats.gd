extends Node

@export var max_level: int = 100
var level: int = 1
var experience: float = 0
var experience_to_next: float = 15

signal level_up(level: int)
signal experience_changed(current: float, max: float)

func add_experience(amount: float):
	print("experince: ", experience)
	experience += amount
	print("experience added: ", amount)
	if experience >= experience_to_next:
		experience -= experience_to_next
		level += 1
		experience_to_next *= 1.25
		emit_signal("level_up", level)
	emit_signal("experience_changed", experience, experience_to_next)
