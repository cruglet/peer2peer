class_name SelfUserMessage
extends BaseUserMessage

const SELF_USER_MESSAGE = preload("uid://b02cugej31j8t")


func _init() -> void:
	_theme_subsequent = &"PanelSentMessage"
	_theme_bottom = &"PanelSentMessageBottom"


static func from_content(dictionary: Dictionary) -> SelfUserMessage:
	var user_message: SelfUserMessage = SELF_USER_MESSAGE.instantiate()
	user_message.message = dictionary.get("body")
	return user_message
