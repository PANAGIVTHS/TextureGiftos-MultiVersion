# As the doctor, at it: a flask, as another mob of the game would throw it
swing @s mainhand
playsound minecraft:entity.witch.throw hostile @a ~ ~ ~ 1 0.7
execute positioned ~ ~1.7 ~ facing entity @e[tag=mobs.aim,limit=1,sort=nearest] eyes positioned ^ ^ ^1.1 run summon splash_potion ~ ~ ~ {Tags:["mobs.new_shot"],Item:{id:"minecraft:splash_potion",count:1,components:{"minecraft:item_model":"mobs:doctor_flask","minecraft:potion_contents":{custom_color:7065154,custom_effects:[{id:"minecraft:poison",duration:120,amplifier:1},{id:"minecraft:nausea",duration:120}]}}}}
execute at @e[tag=mobs.new_shot,limit=1] run function mobs:rig/fling {power:0.95}
