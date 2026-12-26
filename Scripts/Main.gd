extends Node3D
class_name Main

@onready var players_container: Node3D = $PlayersContainer
@onready var main_menu: MainMenuUI = $MainMenuUI
@export var player_scene: PackedScene = preload("res://Characters/Player.tscn")

@onready var multiplayer_chat: MultiplayerChatUI = $MultiplayerChatUI
@onready var inventory_ui: InventoryUI = $InventoryUI

var chat_visible = false
var inventory_visible = false

func _ready():
	if DisplayServer.get_name() == "headless":
		print("Dedicated server starting...")
		Network.HostGame("", Color.TRANSPARENT, Player.SpeciesEnum.Felmitt)
	
	
	
## Setters, Getters...
	Global.ProjectileSpawner = $Projectiles
	Global.ProjectileSyncronizer = $ProjectileSpawner
	Global.ObjectSpawner = $Objects
	Global.ObjectSyncronizer = $ObjectSpawner
	Global.MapNode = $Map
	Global.BlockGrid = $Blocks
	Global.StructureSpawner = $Structures
	Global.PlayerContainer = players_container
	
	
	
## Adding Spawnable Replication
	AddObjectAutospawns()
	
	
	
## Other Stuff
	multiplayer_chat.hide()
	main_menu.show_menu()
	multiplayer_chat.set_process_input(true)

	main_menu.host_pressed.connect(_on_host_pressed)
	main_menu.join_pressed.connect(_on_join_pressed)
	main_menu.quit_pressed.connect(_on_quit_pressed)
	#player.UI.disconnect_pressed.connect(_on_disconnect_pressed)

	#if inventory_ui:
	#	inventory_ui.inventory_closed.connect(_on_inventory_closed)

	if multiplayer_chat:
		multiplayer_chat.message_sent.connect(_on_chat_message_sent)

	if not multiplayer.is_server():
		return

	#Network.connect("player_connected", Callable(self, "_on_player_connected"))
	Network.connect("PlayerConnect", Callable(self, "_on_player_connected"))
	multiplayer.peer_disconnected.connect(_remove_player)



func _on_player_connected(peer_id, player_info):
	_add_player(peer_id, player_info)



func _on_host_pressed(nickname: String, skin: Color, species: Player.SpeciesEnum):
	main_menu.hide_menu()
	print("host pressed")
	Network.HostGame(nickname,skin,species)
	#Network.start_host(nickname, skin)#, species)



func _on_join_pressed(nickname: String, skin: Color, species: Player.SpeciesEnum,address: String):
	main_menu.hide_menu()
	#Network.join_game(nickname, skin, address)
	Network.JoinGame(nickname,skin,species,address)



func _add_player(id: int, player_info : Dictionary):
	if DisplayServer.get_name() == "headless" and id == 1:
		return

	if players_container.has_node(str(id)):
		print("Player Already Exists")
		main_menu.show()
		return
	else:
		main_menu.hide()
		main_menu.hide_menu()
	
	
	Network.AddPlayer(id,player_info)
	
	#var player = player_scene.instantiate()
	#player.name = str(id)
	#player.position = get_spawn_point()
	#players_container.add_child(player, true)
#
	#var nick = Network.players[id]["nick"]
	#player.nickname.text = nick
#
	#var skin_enum = player_info["skin"]
	#var species = player_info["species"]
	#player.set_player_skin(skin_enum, species)



#func get_spawn_point() -> Vector3:
	#var spawn_point = Vector2.from_angle(randf() * 2 * PI) * Network.SpawnRadius # spawn radius
	#return Vector3(spawn_point.x, 0, spawn_point.y)



func _remove_player(id):
	if not multiplayer.is_server() or not players_container.has_node(str(id)):
		return
	
	Network.RemovePlayer(id)
	
	#var player_node = players_container.get_node(str(id))
	#if player_node:
		#player_node.queue_free()
		#if id == multiplayer.get_unique_id():
			#OS.kill(OS.get_process_id())



func _on_quit_pressed() -> void:
	print("quit pressed")
	OS.kill(OS.get_process_id())



func _on_disconnect_pressed() -> void:
	#_remove_player(multiplayer.get_unique_id())
	#main_menu.visible = true
	
	Network.RemovePlayer(multiplayer.get_unique_id())
	main_menu.show_menu()



## ---------- MULTIPLAYER CHAT ----------
func toggle_chat():
	if main_menu.is_menu_visible():
		return

	multiplayer_chat.toggle_chat()
	chat_visible = multiplayer_chat.is_chat_visible()



func is_chat_visible() -> bool:
	return multiplayer_chat.is_chat_visible()



func _input(event):
	if event.is_action_pressed("Chat"):
		toggle_chat()
	elif chat_visible and multiplayer_chat.message.has_focus():
		if event is InputEventKey and event.keycode == KEY_ENTER and event.pressed:
			multiplayer_chat._on_send_pressed()
			get_viewport().set_input_as_handled()
	#elif event.is_action_pressed("Inventory"):
	#	toggle_inventory()
	#elif event is InputEventKey and event.pressed and event.keycode == KEY_F1:
	#	_debug_add_item()
	#elif event is InputEventKey and event.pressed and event.keycode == KEY_F2:
	#	_debug_print_inventory()



func _on_chat_message_sent(message_text: String) -> void:
	var trimmed_message = message_text.strip_edges()
	if trimmed_message == "":
		return # do not send empty messages

	var nick = Network.players[multiplayer.get_unique_id()]["nick"]
	var color = Network.players[multiplayer.get_unique_id()]["team_color"]
	rpc("msg_rpc", nick, trimmed_message, color)



@rpc("any_peer", "call_local")
func msg_rpc(nick, msg, color):
	multiplayer_chat.add_message(nick, msg, color)



## ---------- INVENTORY SYSTEM ----------
#func toggle_inventory():
#	if main_menu.is_menu_visible():
#		return
#
#	var local_player = _get_local_player()
#	if not local_player:
#		return
#
#	inventory_visible = !inventory_visible
#	if inventory_visible:
#		inventory_ui.open_inventory(local_player)
#	else:
#		inventory_ui.close_inventory()
#
#
#
#func is_inventory_visible() -> bool:
#	return inventory_visible
#
#
#
## Additional helper for testing
#func _notification(what):
#	if what == NOTIFICATION_READY:
#		#print("Inventory System Controls:")
#		#print("  Tab - Toggle inventory")
#		#print("  F1 - Add random test item (debug)")
#		#print("  F2 - Print inventory contents (debug)")
#		pass
#
#
#
#func _on_inventory_closed():
#	inventory_visible = false
#
#
#
#func update_local_inventory_display():
#	if inventory_ui:
#		# Always refresh if the UI exists, regardless of visibility
#		inventory_ui.refresh_display()
#		#print("Debug: Inventory display updated from server sync")



func _get_local_player() -> Player:
	var local_player_id = multiplayer.get_unique_id()
	if players_container.has_node(str(local_player_id)):
		return players_container.get_node(str(local_player_id)) as Player
	return null



### Debug functions for testing inventory system
#func _debug_add_item():
#	var local_player = _get_local_player()
#	if local_player:
#		var test_items = ["iron_sword", "health_potion", "leather_armor", "magic_gem", "iron_pickaxe"]
#		var random_item = test_items[randi() % test_items.size()]
#		#print("Debug: Requesting to add ", random_item, " to player ", local_player.name, " (authority: ", local_player.get_multiplayer_authority(), ")")
#		local_player.request_add_item.rpc_id(1, random_item, 1)
#	else:
#		print("Debug: No local player found!")



#func _debug_print_inventory():
#	var local_player = _get_local_player()
#	if local_player and local_player.get_inventory():
#		var inventory = local_player.get_inventory()
#		print("=== Inventory Debug ===")
#		for i in range(inventory.slots.size()):
#			var slot = inventory.get_slot(i)
#			if slot and not slot.is_empty():
#				print("Slot ", i, ": ", slot.item_id, " x", slot.quantity)
#		print("=====================")
#	else:
#		print("No inventory found for local player")



func ToggleMenuVisibilty():
	if main_menu.is_menu_visible():
		main_menu.visible = false
	else:
		main_menu.visible = true



func Disconnect():
	_on_disconnect_pressed()



func AddObjectAutospawns():
	var SpawnableFolder = DirAccess.open("res://Scenes/Spawnables/",)
	for i in SpawnableFolder.get_files():#list_dir_begin():
		var Scene: String = SpawnableFolder.get_next()
		if Scene != "":
			Global.ObjectSyncronizer.add_spawnable_scene(Scene)
			print("Added: ", Scene)
	var TemplateFolder = DirAccess.open("res://Scenes/Templates/",)
	for i in SpawnableFolder.list_dir_begin():
		var Scene: String = TemplateFolder.get_next()
		if Scene != "":
			Global.ObjectSyncronizer.add_spawnable_scene(Scene)
			print(Scene)
