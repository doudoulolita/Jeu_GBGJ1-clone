extends CharacterBody3D

@export var mouse_sensitivity := 0.002

@onready var tele = get_parent().get_node("Television")
@onready var boss = get_parent().get_node("Boss")

@onready var  poney = get_parent().get_node("Poney")
@onready var  bonhomme = get_parent().get_node("Bonhomme")
@onready var  patate = get_parent().get_node("Patate")
@onready var  voiture = get_parent().get_node("Voiture")
@onready var  helico = get_parent().get_node("Helico")

@onready var Player = $pere_noel_13

# Players des animations du joueur
@onready var anim: AnimationPlayer = $pere_noel_13/AnimationPlayer
@onready var anim2: AnimationPlayer = $pere_noel_13/AnimationPlayer2
@onready var anim3: AnimationPlayer = $pere_noel_13/AnimationPlayer3
@onready var anim_combat: AnimationPlayer = $pere_noel_13/AnimationPlayer4
@onready var anim_attaque: AnimationPlayer = $pere_noel_13/AnimationPlayer5
@onready var anim_sucredorge: AnimationPlayer = $pere_noel_13/AnimationPlayer6


var speed = 5.0
const JUMP_VELOCITY = 4.5

var toy = ""

var coups_donnes = 0
var etape_combat = 0

func _ready() -> void:
	# Gestion des mouvements de la souris
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"):
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
		return

	if Input.mouse_mode != Input.MOUSE_MODE_CAPTURED:
		if event is InputEventMouseButton and event.pressed:
			Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
		return

	if event is InputEventMouseMotion:
		rotate_y(-event.relative.x * mouse_sensitivity)

func _physics_process(_delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * _delta

	# Saut
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		anim2.play("rig_pere_noel_jump")

	# Récupère les touches de clavier
	var input_dir := Input.get_vector("Left", "Right", "Up", "Down")

	# déplacement du joueur en fonction des touches ZSQD
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if not direction == Vector3(0, 0, 0):
		velocity.x = direction.x * speed
		velocity.z = direction.z * speed		

		# Lance l'animation de marche
		if anim.current_animation != "rig_pere_noelAction":
			anim.play("rig_pere_noelAction")

		# Tourne le joueur dans la bonne direction		
		Player.rotation.y = deg_to_rad(180.0)
		
		if(Input.is_action_pressed("Right")):
			Player.rotation.y = deg_to_rad(90)
		if(Input.is_action_pressed("Left")):
			Player.rotation.y = deg_to_rad(-90)
		if(Input.is_action_pressed("Down")):
			Player.rotation.y = deg_to_rad(0)			
	else:
		velocity.x = move_toward(velocity.x, 0, speed)
		velocity.z = move_toward(velocity.z, 0, speed)
		anim.pause()

	# Lancement de l'animation de combat avec la touhe B
	if (Input.is_action_just_pressed("Attack1") and boss.player_near_boss == true):
		var target_pos := Vector3(boss.global_position.x, boss.global_position.y, boss.global_position.z)
		look_at(-target_pos, Vector3.UP)
		velocity.x = 0
		velocity.z = 0
		Player.global_rotation.y = deg_to_rad(90)	
		anim_combat.play("rig_pere_noel_combat_debut")
		anim_sucredorge.play("sucre_orge_aggrandissement")	
		etape_combat = 1
		return
		
	if (etape_combat == 1):
			if (Input.is_action_just_pressed("Attack2")):
				var target_pos := Vector3(boss.global_position.x, boss.global_position.y, boss.global_position.z)
				look_at(-target_pos, Vector3.UP)
				velocity.x = 0
				velocity.z = 0
				Player.global_rotation.y = deg_to_rad(90)	
				anim_attaque.play("rig_pere_noel_attaque")	
				coups_donnes +=1
				return	
				
	if(Input.is_action_just_pressed("Fin_combat") and coups_donnes > 0):
		if(coups_donnes > boss.coups_boss):
			anim_attaque.play("rig_pere_noel_victoire")
		elif(coups_donnes < boss.coups_boss):
			anim_attaque.play("rig_pere_noel_defaite")
		elif(coups_donnes == 0 and boss.coups_boss== 0):
			anim_attaque.play("rig_pere_noel_defaite")
		elif(coups_donnes == boss.coups_boss):
			anim_attaque.play("rig_pere_noel_victoire")
		etape_combat = 3
		
		if(etape_combat == 3):	
			if(coups_donnes < boss.coups_boss):
				Player.global_rotation.x = deg_to_rad(0)
				Player.global_rotation.y = deg_to_rad(90)
				Player.global_rotation.z = deg_to_rad(0)
				speed = 0
				anim.pause()
				velocity = Vector3(0,0,0)
			else :
				speed = 5.0

	# Immobilisation des jouets avec	la touche J
	if (bonhomme.player_near == true || poney.player_near == true || patate.player_near == true || voiture.player_near == true || helico.player_near == true):
		if (Input.is_action_just_pressed("Stop")):
			$pere_noel_13.rotation.y = deg_to_rad(0)
			anim2.play("rig_pere_noel_baisse")
		else :
			anim2.pause()
	elif (bonhomme.player_near == false and poney.player_near == false and patate.player_near == false and voiture.player_near == false and helico.player_near == false) : 	
		anim2.pause()
				 

	move_and_slide()	
