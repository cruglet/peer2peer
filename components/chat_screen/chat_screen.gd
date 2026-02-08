class_name ChatScreen
extends Control

@export var chat_v_box_container: VBoxContainer

const SELF_USER_MESSAGE = preload("uid://b02cugej31j8t")
const OTHER_USER_MESSAGE = preload("uid://cnvdecv056tsr")


enum MessageType {
	TEXT
}


func add_message(type: MessageType, author: User, content: Dictionary) -> void:
	match type:
		MessageType.TEXT:
			var previous_message: Node = null
			if chat_v_box_container.get_child_count() > 0:
				previous_message = chat_v_box_container.get_child(chat_v_box_container.get_child_count() - 1)
			
			if User.is_self(author):
				if previous_message and previous_message is SelfUserMessage:
					previous_message.has_subsequent = true
					previous_message.update()
				
				var message: SelfUserMessage = SelfUserMessage.from_content(content)
				chat_v_box_container.add_child(message)
			else:
				if previous_message and previous_message is OtherUserMessage:
					if previous_message.author.uuid.to_string() == author.uuid.to_string():
						previous_message.has_subsequent = true
						previous_message.update()
				
				var message: OtherUserMessage = OtherUserMessage.from_content(content, author)
				chat_v_box_container.add_child(message)


func _ready() -> void:
	var fakeuser: User = User.new()
	fakeuser.name = "f"
	fakeuser.uuid = UUID.generate()
	
	var me: User = User.new()
	me.name = "m"
	me.uuid = UUID.generate()
	User.self_ref = me
	
	await get_tree().create_timer(2).timeout
	add_message(MessageType.TEXT, fakeuser, {"body": "bomba bomba bomba"})
	await get_tree().create_timer(1).timeout
	add_message(MessageType.TEXT, fakeuser, {"body": "asfasfdagdgdas"})
	await get_tree().create_timer(1).timeout
	add_message(MessageType.TEXT, fakeuser, {"body": "werf"})
	
	await get_tree().create_timer(2).timeout
	add_message(MessageType.TEXT, me, {"body": "werf bomba werf"})
	await get_tree().create_timer(1).timeout
	add_message(MessageType.TEXT, me, {"body": "qaewsrdxtcfyvghjbknl"})
	await get_tree().create_timer(1).timeout
	add_message(MessageType.TEXT, me, {"body": "caca"})
