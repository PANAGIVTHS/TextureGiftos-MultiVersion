# Takes what they hold in their hand, and carries it on its sack
tag @s add mobs.locked
execute if entity @s[tag=mobs.thief] run return 0
tag @a[tag=mobs.robbed] remove mobs.robbed
execute on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 positioned ^ ^ ^1.3 run tag @a[gamemode=!creative,gamemode=!spectator,distance=..1.9,limit=1,sort=nearest] add mobs.robbed
execute unless items entity @a[tag=mobs.robbed,limit=1] weapon.mainhand * run return 0
summon item_display ~ ~ ~ {Tags:["mobs.loot","mobs.new_part"],teleport_duration:2,transformation:{translation:[0f,0.25f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[0.7f,0.7f,0.7f]}}
item replace entity @e[type=item_display,tag=mobs.new_part,distance=..2,limit=1] contents from entity @a[tag=mobs.robbed,limit=1] weapon.mainhand
item replace entity @a[tag=mobs.robbed,limit=1] weapon.mainhand with air
tag @s add mobs.new_mob
scoreboard players operation #lead mobs.id = #next mobs.id
scoreboard players operation #next mobs.id = @s mobs.id
execute as @e[type=item_display,tag=mobs.new_part,distance=..2] run function mobs:rig/join
scoreboard players operation #next mobs.id = #lead mobs.id
tag @s remove mobs.new_mob
tag @s add mobs.thief
execute at @a[tag=mobs.robbed] run playsound minecraft:entity.item.pickup hostile @a ~ ~ ~ 1 0.6
title @a[tag=mobs.robbed] actionbar {text:"The goblin stole what you were holding! Kill it to get it back",color:"green"}
tag @a[tag=mobs.robbed] remove mobs.robbed
