extends CharacterBody3D

@onready var player = get_parent().get_node("Player")

@onready var anim_voiture: AnimationPlayer = $AnimationPlayer_voiture

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:	
	# Lance les animations selon le score.
	if(player.score==0):
		print(player.score)
		anim_voiture.play("Voiture_deplacement")
		
	else:
		if(player.score == 4):
			anim_voiture.pause()
