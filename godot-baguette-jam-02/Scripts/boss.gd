extends CharacterBody3D

@onready var player = get_parent().get_node("Player")
@onready var tele = get_parent().get_node("Television")

@onready var anim_boss : AnimationPlayer = $ourson/AnimationPlayer
@onready var deplace_boss : AnimationPlayer = $AnimationPlayer_boss
@onready var attaque_boss : AnimationPlayer = $ourson/AnimationPlayer2
@onready var fin_combat_boss : AnimationPlayer = $ourson/AnimationPlayer3

var coups_boss_random = RandomNumberGenerator.new()
var coups_boss = coups_boss_random.randi_range(0, 10)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	deplace_boss.play("deplacement_boss")
	anim_boss.play("nounours_marche")
	player.player_combat_boss = false

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	# Lance l'animation de combat avec la touche B
	if (Input.is_action_just_pressed("Attack1") and player.player_debut_combat == true):
		var target_player := Vector3(player.global_position.x, player.global_position.y, player.global_position.z)
		look_at(-target_player, Vector3.UP)
		$ourson.global_rotation.y = deg_to_rad(0)	
		velocity.x = 0
		velocity.z = 0
		deplace_boss.pause()
		anim_boss.pause()
		attaque_boss.play("nounours_combat")
		
	if (Input.is_action_just_pressed("Attack2") and player.player_combat_boss == true):
		var target_player := Vector3(player.global_position.x, player.global_position.y, player.global_position.z)
		look_at(-target_player, Vector3.UP)
		$ourson.global_rotation.y = deg_to_rad(0)	
		deplace_boss.pause()
		velocity.x = 0
		velocity.z = 0
		attaque_boss.play("nounours_combat")
		
	if(Input.is_action_just_pressed("Fin_combat") and player.player_fin_combat == true):
		var target_player := Vector3(player.global_position.x, player.global_position.y, player.global_position.z)
		look_at(-target_player, Vector3.UP)
		$ourson.global_rotation.y = deg_to_rad(-90)	
		deplace_boss.pause()	
		velocity.x = 0
		velocity.z = 0

		print("coups boss = " + str(coups_boss))			
		anim_boss.pause()
		if(player.coups_donnes < coups_boss):
			fin_combat_boss.play("nounours_victoire")
		elif(player.coups_donnes > coups_boss):
			fin_combat_boss.play("nounours_defaite")
		elif(player.coups_donnes == 0 and coups_boss== 0):
			fin_combat_boss.play("nounours_defaite")
		elif(player.coups_donnes == coups_boss):
			fin_combat_boss.play("nounours_victoire")
		

func _on_area_player_body_exited(_body: Node3D) -> void:
	deplace_boss.play("deplacement_boss")
	anim_boss.play("nounours_marche")
