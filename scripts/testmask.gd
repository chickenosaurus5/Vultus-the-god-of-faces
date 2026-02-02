extends Area2D

@onready var player: CharacterBody2D = $"../player"

var pos:Vector2


func _ready() -> void:
	global_position=pos

func _on_body_entered(body: Node2D) -> void:
	player.greenMask = true
	queue_free()
