extends CharacterBody2D

var sword_path = preload("res://scenes/sword.tscn")

var playerHealth = 5
var invincibleStat = false
var greenMask = false
var orangeMask = false
var greenMaskState = false
var orangeMaskState = false
var maskVal = 0
var count = 0



const SPEED = 400.0
const JUMP_VELOCITY = -600.0

var heartsList : Array[TextureRect]
var maskList : Array[TextureRect]

@onready var timer: Timer = $Timer

@onready var anim = $AnimatedSprite2D

func _ready() -> void:
	var hearts_parent = $healthBar/HBoxContainer
	var maskParent = $healthBar/maskContainer

	for child in hearts_parent.get_children():
		heartsList.append(child)
	for child in maskParent.get_children():
		maskList.append(child)

func _physics_process(delta: float) -> void:
	if Input.is_action_just_pressed("throw") && !anim.flip_h:
		fireRight()
	if Input.is_action_just_pressed("throw") && anim.flip_h:
		fireLeft()
	if not is_on_floor():
		velocity += get_gravity() * delta
	
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	var maskSwitcher := Input.is_action_just_pressed("interact")
	if maskSwitcher:
		count+=1
		maskVal = count%3
		
	if(greenMask):
		maskList[0].texture = preload("res://assets/inactive.png")
	if(orangeMask):
		maskList[1].texture = preload("res://assets/inactiveOrange.png")
	
	var left_dir := Input.is_key_pressed(KEY_A)
	var right_dir := Input.is_key_pressed(KEY_D)
	var is_running := Input.is_key_pressed(KEY_SHIFT)
		
	if left_dir && right_dir == false:
		velocity.x = -1 * (SPEED * 1.5 if is_running else SPEED)
		anim.flip_h = true	
	elif right_dir && left_dir == false:
		velocity.x = (SPEED * 1.5 if is_running else SPEED)
		anim.flip_h = false
	else:
		velocity.x = 0
		

		
			
	if maskVal == 1 && greenMask:
		greenMaskState = true
		orangeMaskState = false
		if(orangeMask):
			maskList[maskVal-1].texture = preload("res://assets/active.png")
			maskList[maskVal].texture = preload("res://assets/inactiveOrange.png")
		else:
			maskList[maskVal-1].texture = preload("res://assets/active.png")
			
		var target_anim = "idlegreen"
		
		if left_dir && right_dir == false:
			target_anim = "fallgreen" if !is_on_floor() else "runninggreen" if is_running else "walkinggreen" 
			anim.play(target_anim)
			anim.flip_h = true	
		elif right_dir && left_dir == false:
			target_anim = "fallgreen" if !is_on_floor() else "runninggreen" if is_running else "walkinggreen" 
			anim.play(target_anim)
			anim.flip_h = false
		else:
			anim.play(target_anim)
	elif maskVal == 2 && orangeMask:
		greenMaskState = false
		orangeMaskState = true
		if(greenMask):
			maskList[maskVal-1].texture = preload("res://assets/ActiveOrange.png")
			maskList[maskVal-2].texture = preload("res://assets/inactive.png")
		else:
			maskList[maskVal-1].texture = preload("res://assets/activeOrange.png")
		var target_anim = "idleorange"
		
		if left_dir && right_dir == false:
			target_anim = "fallorange" if !is_on_floor() else "runningorange" if is_running else "walkingorange" 
			anim.play(target_anim)
			anim.flip_h = true	
		elif right_dir && left_dir == false:
			target_anim = "fallorange" if !is_on_floor() else "runningorange" if is_running else "walkingorange" 
			anim.play(target_anim)
			anim.flip_h = false
		else:
			anim.play(target_anim)
	else:
		greenMaskState = false
		orangeMaskState = false
		var target_anim = "idle"
		if left_dir && right_dir == false:
			target_anim = "fall" if !is_on_floor() else "running" if is_running else "walking" 
			anim.play(target_anim)
			anim.flip_h = true	
		elif right_dir && left_dir == false:
			target_anim = "fall" if !is_on_floor() else "running" if is_running else "walking" 
			anim.play(target_anim)
			anim.flip_h = false
		else:
			anim.play(target_anim)
	
	if(playerHealth <= 0):
		get_tree().reload_current_scene()

	move_and_slide()
	
func update_hearts():
	for i in range(heartsList.size()):
		heartsList[i].visible = i < playerHealth
func fireRight():
	var sword = sword_path.instantiate()
	sword.pos = $right.global_position
	get_parent().add_child(sword)
func fireLeft():
	var sword = sword_path.instantiate()
	sword.pos = $left.global_position
	sword.scale.x = -1		
	sword.speed = -2000
	get_parent().add_child(sword)
		


func _on_timer_timeout() -> void:
	invincibleStat = false
