class_name OtherUserMessage
extends BaseUserMessage

const OTHER_USER_MESSAGE = preload("uid://cnvdecv056tsr")

var author: User


func _init() -> void:
	_theme_subsequent = &"PanelReceivedMessage"
	_theme_bottom = &"PanelReceivedMessageBottom"


static func from_content(dictionary: Dictionary, msg_author: User = null) -> OtherUserMessage:
	var user_message: OtherUserMessage = OTHER_USER_MESSAGE.instantiate()
	user_message.message = dictionary.get("body")
	user_message.author = msg_author
	return user_message
