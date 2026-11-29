extends Control

var player
@onready var upgrade_1: Button = $VBoxContainer/Upgrade1
@onready var upgrade_2: Button = $VBoxContainer/Upgrade2
@onready var upgrade_3: Button = $VBoxContainer/Upgrade3


func _ready() -> void:
	hide()

func open_menu(target_player):
	player = target_player
	update_buttons()
	show()
	get_tree().paused = true

func close_menu():
	hide()
	get_tree().paused= false

func power_shot() -> void:
	if player.power_shot_level >= 5:
		return
	
	player.bullet_damage += 5
	player.power_shot_level += 1
	close_menu()

func swift_shooter() -> void:
	if player.swift_shooter_level >= 5:
		return
	
	player.shot_cooldown *= 0.8
	player.shoot_timer.wait_time = player.shot_cooldown
	player.swift_shooter_level += 1
	close_menu()

func vitality() -> void:
	if player.vitality_level >= 5:
		return
	
	player.max_health += 20
	player.health += 20
	player.health_bar.max_value = player.max_health
	player.health_bar.value = player.health
	player.vitality_level += 1
	close_menu()
	


func _on_upgrade_1_pressed() -> void:
	power_shot()


func _on_upgade_2_pressed() -> void:
	swift_shooter()


func _on_upgrade_3_pressed() -> void:
	vitality()



func update_buttons() -> void:
	upgrade_1.text = "Power Shot (Level %d/5)" %player.power_shot_level
	upgrade_2.text = "Swift Shooter (Level %d/5)" % player.swift_shooter_level
	upgrade_3.text = "Vitality (Level %d/5)" %player.vitality_level
