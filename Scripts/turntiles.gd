# sliding_door.gd
extends Node2D

func _ready():
	$TriggerArea.body_entered.connect(_on_trigger_entered)
	$TriggerArea.body_exited.connect(_on_trigger_exited)
	$AnimatedSprite2D.animation_finished.connect(_on_animation_finished)
	$AnimatedSprite2D.play("close")

func _on_trigger_entered(body):
	if body.is_in_group("player"):
		$AnimatedSprite2D.play("open")
		# collision BELUM dimatikan, tunggu animasi selesai dulu

func _on_trigger_exited(body):
	if body.is_in_group("player"):
		$AnimatedSprite2D.play("close")
		# langsung aktifkan collision lagi saat mulai menutup
		$DoorBlock.process_mode = Node.PROCESS_MODE_INHERIT

func _on_animation_finished():
	# cek animasi mana yang baru selesai
	if $AnimatedSprite2D.animation == "open":
		$DoorBlock.process_mode = Node.PROCESS_MODE_DISABLED
