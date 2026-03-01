class_name LoyaltySystem
extends Node

var _loyalty_value: float = 50.0


func apply_event(event_name: String) -> void:
	match event_name:
		"player_attack":
			_change(0.2)
		"companion_helped":
			_change(0.5)
		"player_hurt_companion":
			_change(-8.0)
		"player_abandoned_companion":
			_change(-6.0)
		"player_saved_companion":
			_change(10.0)


func get_loyalty_state() -> String:
	if _loyalty_value >= 70.0:
		return "high"
	if _loyalty_value <= 30.0:
		return "low"
	return "neutral"


func _change(amount: float) -> void:
	_loyalty_value = clamp(_loyalty_value + amount, 0.0, 100.0)
