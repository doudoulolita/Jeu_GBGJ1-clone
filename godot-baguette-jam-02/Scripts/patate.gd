extends CharacterBody3D

@onready var player = get_parent().get_node("Player")
@onready var tele = get_parent().get_node("Television")
@onready var fenetre = get_parent().get_node("Fenetre")

@onready var deplace_patate: AnimationPlayer = $AnimationPlayer_patate
@onready var anim_patate: AnimationPlayer = $MR_PATATE_05/AnimationPlayer

var player_near : bool = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	deplace_patate.play("mr_patate_deplacement")
	anim_patate.play("rig_mr_patate_marche")

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:	
	if (Input.is_action_just_pressed("Stop") and player_near == true):
		deplace_patate.pause()
		anim_patate.pause()

func _on_area_player_body_entered(body: Node3D) -> void:
	if(body.name=="Patate"):
		player_near = true
		return

func _on_area_player_body_exited(body: Node3D) -> void:
	if(body.name=="Patate"):
		player_near = false
		return

func _on_area_3d_fenetre_body_entered(body: Node3D) -> void:
	if(body.name=="Patate"):	
		fenetre.window_near = true


func _on_area_3d_fenetre_body_exited(body: Node3D) -> void:
	if(body.name=="Patate"):	
		fenetre.window_near = false
