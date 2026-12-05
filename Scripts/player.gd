extends CharacterBody2D

const BULLET_SCENE= preload("res://Scenes/bullet.tscn")
const SPEED = 150.0

@onready var health_bar: ProgressBar = $UI/HealthBar
@export var max_health: float = 100.0
@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var xp_bar: ProgressBar = $UI/XPBar
@onready var upgrade_menu: Control = $"../CanvasLayer/UpgradeMenu"
@onready var shoot_timer: Timer = $ShootTimer



var health: float
var damage_cooldown: float = 0.0
var xp : int = 0

var bullet_damage: float = 10.0
var shot_cooldown: float = 1.0

var power_shot_level: int = 0
var swift_shooter_level:int = 0
var vitality_level: int = 0


func _ready() -> void:
	health_bar.min_value = 0.0
	health_bar.max_value= max_health
	health_bar.value = health_bar.max_value
	health = max_health
	
	xp_bar.min_value = 0
	xp_bar.max_value = 50
	xp_bar.value = xp
	
	shoot_timer.wait_time = shot_cooldown

func _physics_process(delta: float) -> void:
	var direction := Input.get_vector("left", "right", "up", "down")
	velocity = direction * SPEED
	move_and_slide()
	update_animation(direction)
	if damage_cooldown > 0:
		damage_cooldown -= delta

func update_animation(dir: Vector2) -> void:
	#This is to flip the sprite left or right
	if dir.x >0:
		sprite.flip_h = false
	elif dir.x < 0:
		sprite.flip_h = true
	
	#RUN ANIMATIONS
	if dir != Vector2.ZERO:
		
		#Diagonal movement
		if dir.x != 0 and dir.y!= 0:
			if dir.y > 0:
				sprite.play("Front_Diagonal_run")
			else:
				sprite.play("Back_Diagonal_run")
			
		#Horizontal movement
		elif dir.x != 0:
			sprite.play("Side_run")
		
		#Vertical movement
		elif dir.y > 0:
			sprite.play("Front_run")
		else:
			sprite.play("Back_run")
	
	#Idle animations
	else:
		if sprite.animation == "Front_Diagonal_run":
			sprite.play("Front_Diagonal")
		elif sprite.animation == "Back_Diagonal_run":
			sprite.play("Back_Diagonal_idle")
		elif sprite.animation == "Side_run":
			sprite.play("Side_idle")
		elif sprite.animation == "Front_run":
			sprite.play("Front_idle")
		elif sprite.animation == "Back_run":
			sprite.play("Back_idle")


func _on_shoot_timer_timeout() -> void:
	var enemies = get_tree().get_nodes_in_group("enemies")
	
	if enemies.is_empty():
		return
	
	var nearest_enemy:Node2D = null
	var nearest_distance = INF
	
	for enemy in enemies:
		if enemy is Node2D:
			var distance = global_position.distance_squared_to(enemy.global_position)
			
			if distance < nearest_distance:
				nearest_distance = distance
				nearest_enemy = enemy
	
	if nearest_enemy == null:
		return
	
	var bullet = BULLET_SCENE.instantiate()
	get_tree().current_scene.add_child(bullet)
	
	bullet.global_position = $BulletSpawn. global_position
	
	var direction = (nearest_enemy.global_position - bullet.global_position).normalized()
	bullet.set("direction", direction)
	bullet.damage = bullet_damage

func take_damage(amount: float) -> void:
	if damage_cooldown > 0:
		return
	
	health = clampf(health - amount,0.0,max_health)
	
	health_bar.value = health
	
	
	damage_cooldown = 0.8
	
	
	if health <=0:
		print("Player defeated!")

func add_xp(experience: int):
	xp += experience
	xp_bar.value= xp
	
	if xp >= 50:
		xp = 0
		xp_bar.value = 0
		print("Level Up")
		upgrade_menu.open_menu(self)
		get_tree().paused = true
	print(xp)




func get_upgrade_level(id: String) -> int:
	match id:
		"power_shot": 
			return power_shot_level
		
		"swift_shooter":
			return swift_shooter_level
		
		"vitality":
			return vitality_level
	return 0
