# Macro: {top}
$execute store success score #found mobs.x run spreadplayers ~ ~ 0 78 under $(top) false @e[type=marker,tag=mobs.den]
execute unless score #found mobs.x matches 1 run kill @e[type=marker,tag=mobs.den]
