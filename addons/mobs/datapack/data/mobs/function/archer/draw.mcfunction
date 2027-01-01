# As the body: an NPC cannot hold a bow up, but it does hold a loaded crossbow up. Only its looks: the engine still shoots a bow
execute unless entity @s[tag=mobs.aiming] run playsound minecraft:item.crossbow.loading_middle hostile @a ~ ~ ~ 0.8 0.7
tag @s add mobs.aiming
scoreboard players set @s mobs.state 23
data modify entity @s equipment.mainhand set value {id:"minecraft:crossbow",count:1,components:{"minecraft:item_model":"mobs:archer_bow_drawn","minecraft:charged_projectiles":[{id:"minecraft:arrow",count:1}]}}
