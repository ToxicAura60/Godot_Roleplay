extends Control

func _on_server_pressed() -> void:
	Network.create_server()
	visible = false

func _on_client_pressed() -> void:
	Network.join_server()
	visible = false
