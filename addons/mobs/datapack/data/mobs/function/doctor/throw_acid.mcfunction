# As the doctor, at it: a flask, as another mob of the game would throw it. This one eats through armour and leaves a puddle
swing @s mainhand
playsound minecraft:entity.witch.throw hostile @a ~ ~ ~ 1 0.7
execute positioned ~ ~1.7 ~ facing entity @e[tag=mobs.aim,limit=1,sort=nearest] eyes positioned ^ ^ ^1.1 run summon lingering_potion ~ ~ ~ {Tags:["mobs.new_shot"],Item:{id:"minecraft:lingering_potion",count:1,components:{"minecraft:item_model":"mobs:doctor_flask","minecraft:potion_contents":{custom_color:12088115,custom_effects:[{id:"minecraft:instant_damage",amplifier:0,duration:1},{id:"minecraft:weakness",amplifier:0,duration:400}]}}}}
execute at @e[tag=mobs.new_shot,limit=1] run function mobs:rig/fling {power:0.95}
