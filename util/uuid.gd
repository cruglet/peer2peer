class_name UUID
extends Resource

var _data: PackedByteArray = PackedByteArray()


static func generate() -> UUID:
	var uuid: UUID = UUID.new()
	uuid._data.resize(16)
	for i: int in range(16):
		uuid._data[i] = randi() % 256
	uuid._data[6] = (uuid._data[6] & 0x0F) | 0x40
	uuid._data[8] = (uuid._data[8] & 0x3F) | 0x80
	return uuid


func from_string(string: String) -> UUID:
	var hex: String = string.replace("-", "")
	if hex.length() != 32:
		push_error("Invalid UUID string format")
		return null
	_data.resize(16)
	for i: int in range(16):
		var byte_str: String = hex.substr(i * 2, 2)
		_data[i] = byte_str.hex_to_int()
	return self


func _to_string() -> String:
	if _data.size() != 16:
		return ""
	var hex: String = ""
	for i: int in range(16):
		hex += "%02x" % _data[i]
	return "%s-%s-%s-%s-%s" % [
		hex.substr(0, 8),
		hex.substr(8, 4),
		hex.substr(12, 4),
		hex.substr(16, 4),
		hex.substr(20, 12)
	]
