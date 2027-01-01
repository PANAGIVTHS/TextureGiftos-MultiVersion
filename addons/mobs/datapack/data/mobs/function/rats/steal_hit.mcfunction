# What you eat is theirs
function mobs:rig/strike {ahead:1.2,range:1.7,damage:$RATS_BITE}
playsound minecraft:entity.fox.bite hostile @a ~ ~ ~ 0.8 1.5
execute as @a[tag=mobs.struck,distance=..5,gamemode=!creative,gamemode=!spectator] at @s if items entity @s weapon.mainhand #mobs:food run function mobs:rats/stolen
