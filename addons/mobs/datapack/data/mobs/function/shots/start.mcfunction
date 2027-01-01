# As a mob, at it: something flies at the nearest player. Macro: {kind,up,ahead,life,turn}, turn = degrees beside them
tag @s add mobs.locked
$execute on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 positioned ^ ^$(up) ^$(ahead) run summon marker ~ ~ ~ {Tags:["mobs.shot","mobs.shot_$(kind)","mobs.new_part"]}
$scoreboard players set @e[type=marker,tag=mobs.new_part,distance=..12] mobs.time $(life)
$execute rotated as @s as @e[type=marker,tag=mobs.new_part,distance=..12] at @s facing entity @p[gamemode=!creative,gamemode=!spectator,distance=..48] eyes run rotate @s ~$(turn) ~
tag @e[type=marker,tag=mobs.new_part,distance=..12] remove mobs.new_part
