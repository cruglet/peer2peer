extends Control

@export var collapse_button: Button
@export var reveal_button: Button

var stored_minimum: Vector2i


func _ready() -> void:
	stored_minimum = custom_minimum_size


func _on_collapse_button_pressed() -> void:
	var tween: Tween = create_tween().set_parallel().set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_QUAD)
	tween.tween_property(self, ^"custom_minimum_size:x", 0.0, 0.2)
	collapse_button.hide()
	reveal_button.show()


func _on_reveal_button_pressed() -> void:
	var tween: Tween = create_tween().set_parallel().set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_QUAD)
	tween.tween_property(self, ^"custom_minimum_size:x", stored_minimum.x, 0.2)
	collapse_button.show()
	reveal_button.hide()
