extends Node2D

@export var displays: Array[section_display]

var allAvaliableSectionTypes: Array[Section]=[
	EnemyTurnSection.new(),
	Split.new(),
	DamageSelf.new(),
	Heal.new(),
	DamageAllEnemies.new()
]

func _ready():
	var heal:Section = Heal.new();
	var dmgAll:Section = DamageAllEnemies.new();
	
	Player.instance.add_child(dmgAll)
	
	Wheel.instance.AddNewSection(dmgAll, 20, Color.BLUE,10)
	Wheel.instance.AddNewSection(heal, 20, Color.BLUE,10)
	
	var texture = getNextTexture()
	for display:section_display in displays:
		display.sectionChosen.connect(Choose)
		display.SetTexture(texture)
		
		var sectionPicked = allAvaliableSectionTypes.pick_random()
		display.SetSection(sectionPicked)
		allAvaliableSectionTypes.erase(sectionPicked)

func Choose(section_:Section) ->void:
	for display:section_display in displays:
		display.queue_free()
	
	Wheel.instance.AddNewSection(section_, 5, Color.RED,10)

func getNextTexture() -> Texture2D:
	return Wheel.instance.getNextTexture()
