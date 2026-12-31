scoreboard objectives add dragonslayer dummy
# How the wide cut looks: from settings.json, unless an admin chose another one
data modify storage dragonslayer: looks set value $LOOKS
data modify storage dragonslayer: look.name set value "$DEFAULT_LOOK"
data modify storage dragonslayer: look.name set from storage dragonslayer: chosen_look
