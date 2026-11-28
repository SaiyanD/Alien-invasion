extends Control

var player

func _ready() -> void:
	hide()

func open_menu(target_player):
	player = target_player
	show()
	get_tree().paused = true

func close_menu():
	hide()
	get_tree().paused= false

func power_shot() -> void:
		player.bullet_damage += 5
		close_menu()

func swift_shooter() -> void:
		player.shoot_cooldown *= 0.8
		close_menu()

func vitality() -> void:
		player.max_health += 20
		player.health += 20
		player.health_bar.max_value = player.max_health
		player.health_bar.value = player.health
		close_menu()
	


func _on_upgrade_1_pressed() -> void:
	power_shot()


func _on_upgade_2_pressed() -> void:
	swift_shooter()


func _on_upgrade_3_pressed() -> void:
	vitality()
