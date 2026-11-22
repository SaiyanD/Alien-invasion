extends Control

var player

func _ready() -> void:
	hide()

func open_menu(target_player):
	player = target_player
	show()
	get_tree.paused = true

func close_menu():
	hide()
	get_tree().paused= false
