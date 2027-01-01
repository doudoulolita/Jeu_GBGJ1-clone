extends Node3D

@onready var count = get_parent().get_node("Television/Label3D") as Label3D

@onready var player = get_parent().get_node("Player")
@onready var boss = get_parent().get_node("Boss")

@onready var  poney = get_parent().get_node("Poney")
@onready var  bonhomme = get_parent().get_node("Bonhomme")
@onready var  patate = get_parent().get_node("Patate")
@onready var  voiture = get_parent().get_node("Voiture")
@onready var  helico = get_parent().get_node("Helico")

var score = 0
@onready var Jouets_dic = {}

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	count.text = ""
	score = 0


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	
	# scores affichés en fonction du jouet
	var Jouets_dic = {
		"poney" : poney.player_near,
		"bonhomme" : bonhomme.player_near,
		"mr patate" : patate.player_near,
		"voiture" : voiture.player_near,
		"helico" : helico.player_near
	}

	for key in Jouets_dic.keys() :
		var value = Jouets_dic[key]
		if (Input.is_action_just_pressed("Stop") and value == true):
			score += 1
			count.text = str(score)
			count.text += "\n1 " + key + "\n"
	
	# scores affichés en fonction descoups donnés pendant le combat
	if (player.coups_donnes > 0):
		count.text = "coups père Noel = "+ str(player.coups_donnes)	

	if(player.etape_combat == 3):
		if(player.coups_donnes > boss.coups_boss):
			count.text = "Gagné !" 
			affiche_score()
		elif(player.coups_donnes < boss.coups_boss):
			count.text = "Perdu !"
			affiche_score()
		elif(player.coups_donnes == 0 and boss.coups_boss== 0):
			count.text = "Combat nul !"
			affiche_score()
		elif(player.coups_donnes == boss.coups_boss):
			count.text = "Ex-aequo !"
			affiche_score()

func affiche_score():
	count.text += "\ncoups père Noel = "+ str(player.coups_donnes) + " \ncoups boss = " + str(boss.coups_boss)
