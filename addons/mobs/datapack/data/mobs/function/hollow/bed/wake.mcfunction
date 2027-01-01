# Something breathes on their face
execute as @a[distance=..5,gamemode=!creative,gamemode=!spectator] if data entity @s sleeping_pos run damage @s 0.5 minecraft:generic
execute as @a[distance=..5,gamemode=!creative,gamemode=!spectator] at @s run playsound minecraft:entity.warden.heartbeat hostile @s ~ ~ ~ 2 0.6
execute as @a[distance=..5,gamemode=!creative,gamemode=!spectator] at @s run playsound minecraft:entity.ghast.warn hostile @s ~ ~ ~ 1 0.5
title @a[distance=..5,gamemode=!creative,gamemode=!spectator] actionbar {text:"You are not alone in here",color:"dark_red",italic:true}
scoreboard players set @s mobs.dark 30
tag @s add mobs.woke
