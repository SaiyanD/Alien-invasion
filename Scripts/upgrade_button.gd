extends Button

var upgrade_id: String = ""
var upgrade_name:String = ""
var upgrade_description: String = ""
var upgrade_level: int = 0
var max_level: int = 5

func set_upgrade(id: String, title: String, description: String, level: int, maximum: int) -> void:
	upgrade_id = id
	upgrade_name = title
	upgrade_description = description
	upgrade_level = level
	max_level = maximum
	
	text = "%s (Level %d/%d)\n%s" % [
		upgrade_name,
		upgrade_level,
		max_level,
		upgrade_description
	]


func _pressed() -> void:
	get_parent().get_parent().select_upgrade(upgrade_id)
