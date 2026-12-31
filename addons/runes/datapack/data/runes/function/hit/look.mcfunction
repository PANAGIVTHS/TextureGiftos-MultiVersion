scoreboard players add #steps runes 1
execute positioned ~-0.5 ~-0.5 ~-0.5 as @e[dx=0,dy=0,dz=0,type=!minecraft:item,tag=!runes.me] run function runes:hit/check
execute if score #found runes matches 0 if score #steps runes matches ..16 positioned ^ ^ ^0.3 run function runes:hit/look
