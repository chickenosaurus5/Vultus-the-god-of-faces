extends CharacterBody2D
var pos:Vector2
var speed = 2000

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	global_position=pos


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	velocity=Vector2(speed,0)
	move_and_slide()



func _on_area_2d_body_entered(body: Node2D) -> void:
	body.health -= 1
	body.modulate = Color.RED
	await get_tree().create_timer(0.08).timeout
	body.modulate = Color.WHITE
	if(body.health == 0):
		body.queue_free()
		
	queue_free()	
