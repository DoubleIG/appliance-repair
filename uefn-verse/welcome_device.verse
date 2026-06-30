using { /Fortnite.com/Devices }
using { /Verse.org/Simulation }
using { /UnrealEngine.com/Temporary/Diagnostics }

# Dedicated log channel for this device.
# Using a typed log_channel instead of a bare Print() keeps log output
# filterable and consistent across the project — this is the recommended
# way to do structured logging in Verse.
welcome_log := class(log_channel) {}

# A minimal, clean creative_device.
#
# Drop this onto your island and wire the @editable references in the
# Details panel. The device greets every player when the experience starts
# and prints a message whenever the (optional) button is pressed.
welcome_device := class(creative_device):

	# Logger backed by the channel above. Declared once, reused everywhere.
	Logger : logger = logger{Channel := welcome_log}

	# Optional button. Left as `option` so the device works whether or not
	# a button is assigned in the editor — no null hacks, no magic values.
	@editable
	GreetButton : ?button_device = false

	# The message shown to players. Editable so designers can change copy
	# without touching code.
	@editable
	GreetingMessage : string = "Welcome to the island!"

	# Engine entry point. Runs once when the device starts.
	OnBegin<override>()<suspends>:void =
		Logger.Print("welcome_device started")
		GreetAllPlayers()
		SubscribeToButton()

	# Subscribe the button's interaction event to our handler, if a button
	# was assigned. Handler is a separate method to keep each piece small
	# and single-purpose.
	SubscribeToButton():void =
		if (Button := GreetButton?):
			Button.InteractedWithEvent.Subscribe(OnButtonPressed)

	# Called by the engine with the interacting agent. Reuses the shared
	# greeting helper rather than duplicating message logic.
	OnButtonPressed(Agent : agent):void =
		Greet(Agent)

	# Greet everyone currently in the playspace.
	GreetAllPlayers():void =
		for (Player : GetPlayspace().GetPlayers()):
			Greet(Player)

	# Single source of truth for greeting one agent.
	Greet(Agent : agent):void =
		Logger.Print("Greeting a player: {GreetingMessage}")
