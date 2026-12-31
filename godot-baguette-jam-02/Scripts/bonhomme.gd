extends CharacterBody3D

@onready var player = get_parent().get_node("Player")
@onready var tele = get_parent().get_node("Television")
@onready var fenetre = get_parent().get_node("Fenetre")

@onready var deplace_bonhomme: AnimationPlayer = $AnimationPlayer_bonhomme
@onready var anim_bonhomme: AnimationPlayer = $jouet_humain_04/AnimationPlayer

var player_near : bool = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
		deplace_bonhomme.play("bonhomme_deplacement")
		anim_bonhomme.play("rig_bonhomme_marche")

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:	
	if (Input.is_action_just_pressed("Stop") and player_near == true):
		deplace_bonhomme.pause()
		anim_bonhomme.pause()

func _on_area_player_body_entered(body: Node3D) -> void:
	if(body.name=="Bonhomme"):
		player_near = true
		return		

func _on_area_player_body_exited(body: Node3D) -> void:
	if(body.name=="Bonhomme"):
		player_near = false
		return	
		
		
func _on_area_3d_fenetre_body_entered(body: Node3D) -> void:
	if(body.name=="Bonhomme"):
		fenetre.window_near = true


func _on_area_3d_fenetre_body_exited(body: Node3D) -> void:
	if(body.name =="Bonhomme"):
		fenetre.window_near = false
