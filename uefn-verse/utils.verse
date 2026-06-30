using { /Verse.org/Simulation }

# Small, pure helpers shared across the module.
#
# Every function here is intentionally tiny and side-effect free: easy to
# read, easy to test, easy to reuse. This is the "clean code" style we want
# the rest of the project to follow.

# Clamp an integer into the inclusive [Min, Max] range.
Clamp(Value : int, Min : int, Max : int)<computes>:int =
	if (Value < Min):
		Min
	else if (Value > Max):
		Max
	else:
		Value

# Return the value of an optional, or a caller-supplied default.
# Avoids scattering `if (X := Opt?) ... else ...` everywhere.
OrDefault(Opt : ?int, Default : int)<computes>:int =
	if (Value := Opt?):
		Value
	else:
		Default

# True when the string has no characters. Reads better at call sites than
# comparing lengths inline.
IsEmpty(Text : string)<computes>:logic =
	Text.Length = 0
