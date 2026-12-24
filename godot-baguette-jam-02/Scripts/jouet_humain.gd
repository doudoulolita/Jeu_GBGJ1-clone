extends CharacterBody3D

@onready var player = get_parent().get_node("Player")

@onready var deplace_bonhomme: AnimationPlayer = $AnimationPlayer_bonhomme
@onready var anim_bonhomme: AnimationPlayer = $jouet_humain_04/AnimationPlayer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:	
	# Lance les animations selon le score.
	if(player.score==0):
		print(player.score)
		deplace_bonhomme.play("bonhomme_deplacement")
		anim_bonhomme.play("rig_bonhomme_marche")
	elif(player.score == 2):
			deplace_bonhomme.pause()
			anim_bonhomme.pause()
