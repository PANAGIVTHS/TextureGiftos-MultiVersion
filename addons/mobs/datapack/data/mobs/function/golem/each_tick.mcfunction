execute if entity @s[tag=mobs.beaming] run function mobs:golem/beam
execute if entity @s[tag=mobs.beaming,tag=!mobs.busy] run tag @s remove mobs.beaming
