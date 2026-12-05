extends Node


var player
var available_upgrades: Array = []
var selected_upgrades: Array = []

func get_available_upgrades() -> Array:
	available_upgrades.clear()
	
	for id in UpgradeData.UPGRADES:
		var upgrade = UpgradeData.UPGRADES[id]
		
		if player.get_upgrade_level(id) < upgrade["max_level"]:
			available_upgrades.append(id)
			
	return available_upgrades

func get_random_upgrades() -> Array:
	var pool = get_available_upgrades()
	pool.shuffle()
	
	var choices = []
	
	for i in range(min(3,pool.size())):
		choices.append(pool[i])
	return choices
