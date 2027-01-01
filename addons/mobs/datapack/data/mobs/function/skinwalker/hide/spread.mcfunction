# Macro: {top}. Below trees and roofs too
scoreboard players set #high mobs.x 0
$execute store result score #high mobs.x run spreadplayers ~ ~ 0 20 under $(top) false @e[type=marker,tag=mobs.hideout,distance=..1]
