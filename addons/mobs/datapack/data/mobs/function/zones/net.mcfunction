# As whoever stepped into it
function mobs:shots/webbed
playsound minecraft:block.cobweb.place hostile @a ~ ~ ~ 1 0.7
execute as @n[type=marker,tag=mobs.zone_net,distance=..1.5] at @s run function mobs:zones/end
# Every spider around feels that
scoreboard players set @e[type=mannequin,tag=mobs.spider,distance=..32] mobs.wait 1
