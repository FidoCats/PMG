extends Node

@export var items: Dictionary = {}

func _ready():
	_load_items()

func get_item(item_id: String) -> Item:
	return items.get(item_id)

func has_item(item_id: String) -> bool:
	return items.has(item_id)

func get_all_items() -> Dictionary:
	return items

func _load_items():
	_create_sample_items()

func _create_sample_items():
	var placeholder_icon = load("res://Stuff/Images/FluffersDaCat.png")

	# Basic sword
	var iron_sword = Item.new()
	iron_sword.id = "iron_sword"
	iron_sword.name = "Iron Sword"
	iron_sword.description = "A sturdy iron sword. Good for combat."
	iron_sword.item_type = Item.ItemType.WEAPON
	iron_sword.rarity = Item.ItemRarity.COMMON
	iron_sword.stackable = false
	iron_sword.value = 50
	iron_sword.icon = placeholder_icon
	items[iron_sword.id] = iron_sword

	# Health potion
	var health_potion = Item.new()
	health_potion.id = "health_potion"
	health_potion.name = "Health Potion"
	health_potion.description = "Restores health when consumed."
	health_potion.item_type = Item.ItemType.CONSUMABLE
	health_potion.rarity = Item.ItemRarity.COMMON
	health_potion.stackable = true
	health_potion.max_stack = 10
	health_potion.value = 25
	health_potion.icon = placeholder_icon
	items[health_potion.id] = health_potion

	# Leather armor
	var leather_armor = Item.new()
	leather_armor.id = "leather_armor"
	leather_armor.name = "Leather Armor"
	leather_armor.description = "Basic protection made from leather."
	leather_armor.item_type = Item.ItemType.ARMOR
	leather_armor.rarity = Item.ItemRarity.UNCOMMON
	leather_armor.stackable = false
	leather_armor.value = 75
	leather_armor.icon = placeholder_icon
	items[leather_armor.id] = leather_armor

	# Magic gem
	var magic_gem = Item.new()
	magic_gem.id = "magic_gem"
	magic_gem.name = "Magic Gem"
	magic_gem.description = "A mysterious gem that glows with inner light."
	magic_gem.item_type = Item.ItemType.MISC
	magic_gem.rarity = Item.ItemRarity.RARE
	magic_gem.stackable = true
	magic_gem.max_stack = 5
	magic_gem.value = 200
	magic_gem.icon = placeholder_icon
	items[magic_gem.id] = magic_gem

	# Pickaxe tool
	var pickaxe = Item.new()
	pickaxe.id = "iron_pickaxe"
	pickaxe.name = "Iron Pickaxe"
	pickaxe.description = "A mining tool for gathering resources."
	pickaxe.item_type = Item.ItemType.TOOL
	pickaxe.rarity = Item.ItemRarity.COMMON
	pickaxe.stackable = false
	pickaxe.value = 100
	pickaxe.icon = placeholder_icon
	items[pickaxe.id] = pickaxe

## H&K USP Match
	var USPM = Item.new()
	USPM.id = "USPM"
	USPM.name = "H&K USP Match"
	USPM.description = "An attempt at remaking a real weapon. This is a test..."
	USPM.item_type = Item.ItemType.WEAPON
	USPM.rarity = Item.ItemRarity.UNCOMMON
	USPM.stackable = false
	USPM.value = 165
	USPM.icon = placeholder_icon
	USPM.scene = preload("res://Scenes/Items/Weapons/Firearms/hk_usp_match_attempt.tscn")
	items[USPM.id] = USPM

## Remington M870
	var M870 = Item.new()
	M870.id = "M870"
	M870.name = "Remington M870"
	M870.description = "Ah yes, this weapon can definitely chamber more than 1 shell yes yes..."
	M870.item_type = Item.ItemType.WEAPON
	M870.rarity = Item.ItemRarity.RARE
	M870.stackable = false
	M870.value = 215
	M870.icon = placeholder_icon
	M870.scene = preload("res://Scenes/Items/Weapons/Firearms/RemingtonM870 but bad.tscn")
	items[M870.id] = M870

## Flashlight
	var FLASHLIGHT = Item.new()
	FLASHLIGHT.id = "FLASHLIGHT"
	FLASHLIGHT.name = "Cheap 4.5V Flashlight"
	FLASHLIGHT.description = "Basic company issued 4.5 Volt FLASHLIGHT."
	FLASHLIGHT.item_type = Item.ItemType.USABLE
	FLASHLIGHT.rarity = Item.ItemRarity.COMMON
	FLASHLIGHT.stackable = false
	FLASHLIGHT.value = 55
	FLASHLIGHT.icon = placeholder_icon
	FLASHLIGHT.scene = preload("res://Scenes/Items/Usables/flashlight.tscn")
	items[FLASHLIGHT.id] = FLASHLIGHT

## Spear
	var SPEAR = Item.new()
	SPEAR.id = "SPEAR"
	SPEAR.name = "Spear"
	SPEAR.description = "A piece of sharpened rebar."
	SPEAR.item_type = Item.ItemType.WEAPON
	SPEAR.rarity = Item.ItemRarity.COMMON
	SPEAR.stackable = false
	SPEAR.value = 1
	SPEAR.icon = placeholder_icon
	SPEAR.scene = preload("res://Scenes/Items/Weapons/Melee/spear.tscn")
	items[SPEAR.id] = SPEAR

## Deletinator
	var DELETINATOR = Item.new()
	DELETINATOR.id = "DELETINATOR"
	DELETINATOR.name = "Deletinator 9000"
	DELETINATOR.description = "Delete Tool :]."
	DELETINATOR.item_type = Item.ItemType.TOOL
	DELETINATOR.rarity = Item.ItemRarity.DEBUG
	DELETINATOR.stackable = false
	DELETINATOR.value = 9999999999
	DELETINATOR.icon = placeholder_icon
	DELETINATOR.scene = preload("res://Scenes/Items/Usables/Deletinator9000.tscn")
	items[DELETINATOR.id] = DELETINATOR

## Bullshisher
	var BULLSHISHER = Item.new()
	BULLSHISHER.id = "BULLSHISHER"
	BULLSHISHER.name = "BULLSHISHER"
	BULLSHISHER.description = "MessMaker."
	BULLSHISHER.item_type = Item.ItemType.WEAPON
	BULLSHISHER.rarity = Item.ItemRarity.EPIC
	BULLSHISHER.stackable = false
	BULLSHISHER.value = 500
	BULLSHISHER.icon = placeholder_icon
	BULLSHISHER.scene = preload("res://Scenes/Items/Usables/RandomBullshishGo.tscn")
	items[BULLSHISHER.id] = BULLSHISHER

## BlockPlacer
	var BLOCKPLACER = Item.new()
	BLOCKPLACER.id = "BLOCKPLACER"
	BLOCKPLACER.name = "block_placer"
	BLOCKPLACER.description = "a_debug_building_tool."
	BLOCKPLACER.item_type = Item.ItemType.TOOL
	BLOCKPLACER.rarity = Item.ItemRarity.DEBUG
	BLOCKPLACER.stackable = false
	BLOCKPLACER.value = 99999999
	BLOCKPLACER.icon = placeholder_icon
	BLOCKPLACER.scene = preload("res://Scenes/Items/Usables/block_placer.tscn")
	items[BLOCKPLACER.id] = BLOCKPLACER

## Blacklight
	var Blacklight = Item.new()
	Blacklight.id = "BLACKLIGHT"
	Blacklight.name = "Blacklight"
	Blacklight.description = "A simple blacklight for doing... Something...."
	Blacklight.item_type = Item.ItemType.USABLE
	Blacklight.rarity = Item.ItemRarity.RARE
	Blacklight.stackable = false
	Blacklight.value = 95
	Blacklight.icon = preload("res://Stuff/Images/MuzzleFlash3.png")
	Blacklight.scene = preload("res://Scenes/Items/Usables/black_light.tscn")
	items[Blacklight.id] = Blacklight

## Fragmetation Grenade
	var Frag = Item.new()
	Frag.id = "FRAG"
	Frag.name = "Fragmentation Grenade"
	Frag.description = "An explosive weapon, intended for throwing. And no you cannot 'Cook' it"
	Frag.item_type = Item.ItemType.THROWABLE
	Frag.rarity = Item.ItemRarity.COMMON
	Frag.stackable = true
	Frag.value = 100
	Frag.icon = preload("res://Stuff/Images/FelmitFace (14.10.2026)/HappyOpen.png")
	Frag.scene = preload("res://Scenes/Items/Throwables/grenade.tscn")
	items[Frag.id] = Frag
	
	var OPS = Item.new()
	OPS.id = "OPSMRP"
	OPS.name = "OPS M.R.P 1911"
	OPS.description = "A highly modified version of an airsoft pistol now made to fire .45ACP"
	OPS.item_type = Item.ItemType.WEAPON
	OPS.rarity = Item.ItemRarity.UNCOMMON
	OPS.stackable = false
	OPS.value = 110
	OPS.icon = preload("res://Stuff/Images/SeaweedFaceBlink.png")
	OPS.scene = preload("res://Scenes/Items/Weapons/Firearms/OSPMRP1911.tscn")
	items[OPS.id] = OPS

	var M4 = Item.new()
	M4.id = "M4A1"
	M4.name = M4.id
	M4.item_type = Item.ItemType.WEAPON
	M4.rarity = Item.ItemRarity.RARE
	M4.stackable = false
	M4.value = 275
	M4.scene = preload("res://Scenes/Items/Weapons/Firearms/M4A1.tscn")
	items[M4.id] = M4



func add_item_to_database(item: Item) -> bool:
	if item.id.is_empty():
		push_error("Cannot add item with empty ID to database")
		return false

	if items.has(item.id):
		push_warning("Item with ID '" + item.id + "' already exists in database. Overwriting.")

	items[item.id] = item
	return true

func remove_item_from_database(item_id: String) -> bool:
	if items.has(item_id):
		items.erase(item_id)
		return true
	return false
