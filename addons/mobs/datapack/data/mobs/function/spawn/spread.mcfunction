# Macro: {top}. Somewhere on solid ground, not far above the player. In a cave that is in the cave
$execute store success score #found mobs.x run spreadplayers ~ ~ 0 46 under $(top) false @e[type=marker,tag=mobs.place]
execute unless score #found mobs.x matches 1 run kill @e[type=marker,tag=mobs.place]
