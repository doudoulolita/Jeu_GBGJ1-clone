extends CharacterBody3D

@onready var player = get_parent().get_node("Player")

@onready var deplace_helico: AnimationPlayer = $AnimationPlayer_helico
@onready var anim_helico_ailes: AnimationPlayer = $helico_03/AnimationPlayer
@onready var anim_helico_rotor: AnimationPlayer = $helico_03/AnimationPlayer_R

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	deplace_helico.play("deplacement_helico")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:	
	# Lance les animations selon le score.
	if(player.score==0):
		print(player.score)
		deplace_helico.play("deplacement_helico")
	elif(player.score == 5):
			deplace_helico.pause()
			anim_helico_ailes.pause()
			anim_helico_rotor.pause()
			position.y = 0
