extends CharacterBody2D
var gravity = 10
var speed = 300
var health = 5
var count = 0
@onready var player: CharacterBody2D = $"../player"

@onready var r_cBleft: RayCast2D = $RCbotLeft
@onready var r_cBright: RayCast2D = $RCbotRight

var greenMask = preload("res://scenes/greenMask.tscn")

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D

func _process(delta: float) -> void:
	if(health == 0 && !count):
		fire()
		count = 1
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	velocity.x = -speed
	if (r_cBleft.is_colliding() && velocity.x < 0):
		speed *= -1
		animated_sprite_2d.flip_h = true;

	if(r_cBright.is_colliding() && velocity.x > 0):
		speed *= -1
		animated_sprite_2d.flip_h = false;
	move_and_slide()
		
func fire():
	var Gmask = greenMask.instantiate()
	Gmask.pos = $spawner.global_position 
	get_parent().add_child(Gmask)
	
	
	
