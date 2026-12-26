extends CharacterBody3D

@onready var player = get_parent().get_node("Player")
@onready var tele = get_parent().get_node("Television")

@onready var anim_boss : AnimationPlayer = $ourson/AnimationPlayer
@onready var deplace_boss : AnimationPlayer = $AnimationPlayer_boss

var coups_boss = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	deplace_boss.play("deplacement_boss")
	anim_boss.play("nounours_marche")

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	# Lance l'animation de combat avec la touche B
	if (Input.is_action_pressed("Attack1") and player.player_near_boss == true):
		var target_player := Vector3(player.global_position.x, player.global_position.y, player.global_position.z)
		look_at(-target_player, Vector3.UP)
		$ourson.global_rotation.y = deg_to_rad(0)	
		deplace_boss.pause()
		velocity.x = 0
		velocity.z = 0
		anim_boss.play("nounours_combat")
		player.player_combat_boss = true
		
	if (Input.is_action_just_pressed("Attack2") and player.player_combat_boss == true):
		var target_player := Vector3(player.global_position.x, player.global_position.y, player.global_position.z)
		look_at(-target_player, Vector3.UP)
		$ourson.global_rotation.y = deg_to_rad(0)	
		deplace_boss.pause()
		velocity.x = 0
		velocity.z = 0
		anim_boss.play("nounours_combat")
		player.player_combat_boss = true
		
	if (player.player_combat_boss == true):
		var target_player := Vector3(player.global_position.x, player.global_position.y, player.global_position.z)
		look_at(-target_player, Vector3.UP)
		$ourson.global_rotation.y = deg_to_rad(-90)	
		deplace_boss.pause()
		velocity.x = 0
		velocity.z = 0
		
		if(Input.is_action_pressed("Attack2")):
			anim_boss.play("nounours_combat")
			var coups_boss_random = RandomNumberGenerator.new()
			coups_boss = coups_boss_random.randi_range(0, 10)
			print("coups boss = " + str(coups_boss))

func _on_area_player_body_exited(_body: Node3D) -> void:
	deplace_boss.play("deplacement_boss")
	anim_boss.play("nounours_marche")
