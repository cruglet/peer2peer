class_name BaseUserMessage
extends VBoxContainer

@export var message: String:
	set(m):
		if _content:
			_content.text = m
		message = m

@export var has_subsequent: bool = false

@export_group("Internal")
@export var _panel_container: PanelContainer
@export var _status_container: HBoxContainer
@export var _content: Label

var _theme_subsequent: StringName
var _theme_bottom: StringName


func _ready() -> void:
	_update_visual_state()


func update() -> void:
	_update_visual_state()


func _update_visual_state() -> void:
	if has_subsequent:
		_panel_container.theme_type_variation = _theme_subsequent
		_status_container.hide()
	else:
		_panel_container.theme_type_variation = _theme_bottom
		_status_container.show()
