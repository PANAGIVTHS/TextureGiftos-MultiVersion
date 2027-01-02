# Here: only the model. Nothing of it can be hit, and it hits nobody
summon item_display ~ ~0.9 ~ {Tags:["mobs.fake","mobs.new_fake","mobs.new_mob"]}
execute positioned ~ ~0.9 ~ run function mobs:hollow/rig
execute as @e[type=item_display,tag=mobs.new_fake] on passengers run function mobs:hollow/fakes/part
tag @e[type=item_display,tag=mobs.new_fake] remove mobs.new_mob
