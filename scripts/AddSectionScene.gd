extends Node2D

@export var displays: Array[section_display]
@export var strength:int

const weight:float = 0.2

var allAvaliableSectionTypes: Array[Section]=[
	Heal.new(),
	DamageAllEnemies.new(),
	Bomb.new(),
	TurnHPIntoBlock.new()
]

func start():
	for display:section_display in displays:
		display.visible = true
		
	var heal:Section = Heal.new();
	var dmgAll:Section = DamageAllEnemies.new();
	
	Player.instance.add_child(dmgAll)
	
	var texture = getNextTexture()
	var chosenAlready : Array[Section]
	
	for display:section_display in displays:
		if not display.sectionChosen.is_connected(Choose):
			display.sectionChosen.connect(Choose)
		display.SetTexture(texture)
		
		var sectionPicked = allAvaliableSectionTypes.pick_random()
		chosenAlready.append(sectionPicked)
		allAvaliableSectionTypes.erase(sectionPicked)
		display.SetSection(sectionPicked)
	
	allAvaliableSectionTypes += chosenAlready

func Choose(section_:Section) ->void:
	for display:section_display in displays:
		display.visible = false
	
	Wheel.instance.AddNewSectionByPercentage(section_, weight, Color.RED,strength)
	listOption.canEnterBattle = true;

func getNextTexture() -> Texture2D:
	return Wheel.instance.getNextTexture()
