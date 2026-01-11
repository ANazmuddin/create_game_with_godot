extends Area2D

@onready var game_manager = %GameManager
@onready var animation_player = $AnimationPlayer

func _on_body_entered(body):
	game_manager.add_point()
	# Disable collision dulu supaya ga detect 2x
	$CollisionShape2D.call_deferred("set_disabled", true)
	animation_player.play("pickup")
	await animation_player.animation_finished
	# Hapus setelah frame ini selesai
	call_deferred("queue_free")
