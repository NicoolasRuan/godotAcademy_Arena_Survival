extends Node

signal message_sent(message: String)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print("Iniciando experimento...")
	
	message_sent.connect(receiver_one)
	message_sent.connect(receiver_two)
	message_sent.disconnect(receiver_one)
	
	print(message_sent.is_connected(receiver_one))
	print(message_sent.is_connected(receiver_two))
	message_sent.emit("Ola, mundo!")

func receiver_one(message: String) -> void:
	print("Receptor 01 recebeu: ", message)
	
func receiver_two(message: String) -> void:
	print("Receptor 02 recebeu: ", message)
