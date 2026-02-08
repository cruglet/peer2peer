class_name User
extends RefCounted

static var self_ref: User

enum Status {
	ONLINE,
	IDLE,
	OFFLINE,
}

@export var name: String
@export var uuid: UUID
@export var status: Status


static func is_self(user: User) -> bool:
	if not self_ref or not user:
		return false
	return self_ref.uuid == user.uuid
