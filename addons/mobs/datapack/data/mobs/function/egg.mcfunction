# A marker from one of our spawn eggs: the mob appears here
execute if entity @s[tag=mobs.spawn_troll] run function mobs:troll/summon
execute if entity @s[tag=mobs.spawn_knight] run function mobs:knight/summon
kill @s
