extends Node2D

@onready var player_controll: PlayerControll = $".."
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var sprite_run_right: Sprite2D = $run_right
@onready var sprite_idle: Sprite2D = $idle
@onready var sprite_jump_start: Sprite2D = $jump_start
@onready var sprite_jump_fall: Sprite2D = $jump_fall

func _ready() -> void:
	pass

func hide_all_sprites() -> void:
	sprite_run_right.visible = false
	sprite_idle.visible = false
	sprite_jump_start.visible = false
	sprite_jump_fall.visible = false

func _process(delta: float) -> void:
	var balik = player_controll.direction == -1
	
	hide_all_sprites()  # reset dulu setiap frame
	
	# Prioritas: jump dulu dicek sebelum gerak horizontal
	if not player_controll.is_on_floor():
		if player_controll.velocity.y < 0:
			# Naik
			sprite_jump_start.visible = true
			sprite_jump_start.flip_h = balik
			animation_player.play("jump")
		else:
			# Turun / jatuh
			sprite_jump_fall.visible = true
			sprite_jump_fall.flip_h = balik
			animation_player.play("jump_2")
			
	elif abs(player_controll.velocity.x) > 0.0:
		sprite_run_right.visible = true
		sprite_run_right.flip_h = balik
		animation_player.play("run_right")
		
	else:
		sprite_idle.visible = true
		sprite_idle.flip_h = balik
		animation_player.play("idle")
