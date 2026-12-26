extends CharacterBody3D

@export var mouse_sensitivity := 0.002

@onready var tele = get_parent().get_node("Television")
@onready var boss = get_parent().get_node("Boss")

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

var player_near_boss : bool = false
var player_near_toy: bool = false

var toy = ""

var coups_donnes = 0
var player_debut_combat : bool = false
var player_combat_boss : bool = false
var player_fin_combat : bool = false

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
	if (Input.is_action_just_pressed("Attack1") and player_near_boss == true):
		var target_pos := Vector3(boss.global_position.x, boss.global_position.y, boss.global_position.z)
		look_at(-target_pos, Vector3.UP)
		velocity.x = 0
		velocity.z = 0
		Player.global_rotation.y = deg_to_rad(90)	
		anim_combat.play("rig_pere_noel_combat_debut")
		anim_sucredorge.play("sucre_orge_aggrandissement")	
		player_debut_combat = true	

		
	if (Input.is_action_just_pressed("Attack2") and player_debut_combat == true):
		var target_pos := Vector3(boss.global_position.x, boss.global_position.y, boss.global_position.z)
		look_at(-target_pos, Vector3.UP)
		velocity.x = 0
		velocity.z = 0
		Player.global_rotation.y = deg_to_rad(90)	
		anim_attaque.play("rig_pere_noel_attaque")
		coups_donnes +=1
		print("coups père Noel = "+ str(coups_donnes))	
		player_combat_boss = true	
		
	if(Input.is_action_just_pressed("Fin_combat") and player_combat_boss == true):
		if(coups_donnes > boss.coups_boss):
			anim_attaque.play("rig_pere_noel_victoire")
		elif(coups_donnes < boss.coups_boss):
			anim_attaque.play("rig_pere_noel_defaite")
		elif(coups_donnes == 0 and boss.coups_boss== 0):
			anim_attaque.play("rig_pere_noel_defaite")
		elif(coups_donnes == boss.coups_boss):
			anim_attaque.play("rig_pere_noel_victoire")
		player_fin_combat= true

	# Immobilisation des jouets avec	la touche J
	if (Input.is_action_just_pressed("Stop") and player_near_toy == true):
		$pere_noel_13.rotation.y = deg_to_rad(0)
		anim2.play("rig_pere_noel_baisse")

	move_and_slide()

# Gestion entrée dans l'Area3D des jouets
func _on_area_poney_body_entered(body: Node3D) -> void:
	if(body.name=="Player"):
		player_near_toy = true
		toy = "poney"
		
func _on_area_bonhomme_body_entered(body: Node3D) -> void:
	if(body.name=="Player"):
		player_near_toy = true
		toy = "bonhomme"

func _on_area_patate_body_entered(body: Node3D) -> void:
	if(body.name=="Player"):
		player_near_toy = true
		toy = "patate"

func _on_area_voiture_body_entered(body: Node3D) -> void:
	if(body.name=="Player"):
		player_near_toy = true
		toy = "voiture"

# collision Area helico
func _on_area_3d_body_entered(body: Node3D) -> void:
	if(body.name=="Player"):
		player_near_toy = true

# Gestion sortie de l'area3D des jouets
func _on_area_poney_body_exited(body: Node3D) -> void:
	if(body.name=="Player"):
		player_near_toy = false

func _on_area_bonhomme_body_exited(body: Node3D) -> void:
	if(body.name=="Player"):
		player_near_toy = false

func _on_area_patate_body_exited(body: Node3D) -> void:
	if(body.name=="Player"):
		player_near_toy = false

func _on_area_voiture_body_exited(body: Node3D) -> void:
	if(body.name=="Player"):
		player_near_toy = false
		
# Gestion sortie collision hélico
func _on_area_3d_body_exited(body: Node3D) -> void:
	if(body.name=="Player"):
		player_near_toy = false
		
# Gestion collision boss
func _on_area_boss_body_entered(body: Node3D) -> void:
	if(body.name=="Player"):
		player_near_boss = true
