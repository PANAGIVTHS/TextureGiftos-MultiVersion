# Like shots/start, but it is a thing. Macro: {item,kind,up,ahead,life,turn}. Skinned mobs throw from their own hand
$execute rotated ~ 0 positioned ^ ^$(up) ^$(ahead) run summon item_display ~ ~ ~ {teleport_duration:1,item:$(item),item_display:"fixed",Tags:["mobs.shot","mobs.shot_$(kind)","mobs.new_part"]}
$scoreboard players set @e[type=item_display,tag=mobs.new_part,distance=..6] mobs.time $(life)
$execute as @e[type=item_display,tag=mobs.new_part,distance=..6] at @s facing entity @p[gamemode=!creative,gamemode=!spectator,distance=..48] eyes run rotate @s ~$(turn) ~
tag @e[type=item_display,tag=mobs.new_part,distance=..6] remove mobs.new_part
