extends Node2D
class_name TrainDoor

@export var door: AnimatedSprite2D
@export var collision: CollisionShape2D

var _is_open := false

@export var is_open: bool:
	get:
		return _is_open
	set(value):
		if _is_open == value:
			return

		_is_open = value
		_apply_state()

func _ready():
	_apply_state()

func _apply_state():
	if _is_open:
		door.play("open")
		collision.disabled = true
	else:
		door.play("close")
		collision.disabled = false

func open_door():
	if !multiplayer.is_server():
		return

	is_open = true

func close_door():
	if !multiplayer.is_server():
		return

	is_open = false
