extends CharacterBody2D
var gravity = 10
var dirStatus = false
var speed = 100
var health = 3
@onready var player: CharacterBody2D = $"../player"

@onready var area_2d: Area2D = $Area2D



@onready var r_cBleft: RayCast2D = $RCbotLeft
@onready var r_cBright: RayCast2D = $RCbotRight

@onready var r_ctop_left: RayCast2D = $RCtopLeft
@onready var r_ctop_right: RayCast2D = $RCtopRight

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	velocity.x = -speed
	velocity.y += gravity
	if (r_cBleft.is_colliding() && !r_ctop_left.is_colliding()) || (r_cBright.is_colliding() && !r_ctop_right.is_colliding()):
		velocity.y -= 30
	if (r_cBleft.is_colliding() && r_ctop_left.is_colliding() && velocity.x < 0):
		speed *= -1
		animated_sprite_2d.flip_h = true;
		
	if(r_cBright.is_colliding() && r_ctop_right.is_colliding() && velocity.x > 0):
		speed *= -1
		animated_sprite_2d.flip_h = false;
		
	if(dirStatus && !player.greenMaskState):
		animated_sprite_2d.play("run")
		if(player.global_position.x > global_position.x):
			animated_sprite_2d.flip_h = true
			speed = -300
		else:
			speed = 300
			animated_sprite_2d.flip_h = false
	if(player.maskVal == 1 && player.greenMaskState):
		area_2d.set_collision_mask_value(2, false)
	else:
		area_2d.set_collision_mask_value(2, true)
	
	move_and_slide()
	





func _on_player_detector_left_body_entered(body: Node2D) -> void:
	
	dirStatus = true





	

func _on_player_detector_left_body_exited(body: Node2D) -> void:	
	animated_sprite_2d.play("walk")
	if(velocity.x > 0):
		speed = -100
	else:
		speed = 100
	dirStatus = false
	
