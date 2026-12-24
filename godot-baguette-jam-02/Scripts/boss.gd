extends CharacterBody3D

@onready var player = get_parent().get_node("Player")

@onready var anim_boss : AnimationPlayer = $ourson/AnimationPlayer
@onready var deplace_boss : AnimationPlayer = $AnimationPlayer_boss

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	deplace_boss.play("deplacement_boss")
	anim_boss.play("nounours_marche")

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	# Lance l'animation de combat avec la touche B
	if (Input.is_action_pressed("Attack") and player.player_near == true):
		var target_player := Vector3(player.global_position.x, player.global_position.y, player.global_position.z)
		look_at(target_player, Vector3.UP)
		$ourson.global_rotation.y = - player.global_rotation.y
		deplace_boss.pause()
		anim_boss.play("nounours_combat")	
