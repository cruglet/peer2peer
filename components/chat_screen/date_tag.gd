extends VBoxContainer

const MONTH_NAMES: PackedStringArray = [
	"UNK",
	"JAN", "FEB", "MAR", "APR", "MAY", "JUN",
	"JUL", "AUG", "SEP", "OCT", "NOV", "DEC"
]


@export var date: String
@export var today: bool = false

@export_group("Internal")
@export var _date_label: Label


func _ready() -> void:
	if today:
		set_date(Time.get_date_dict_from_system())


func set_date(time: Dictionary) -> void:
	var year: int = time.get("year")
	var month: int = time.get("month")
	var day: int = time.get("day")
	
	_date_label.text = "%s %s, %s" % [MONTH_NAMES.get(month), day, year]
