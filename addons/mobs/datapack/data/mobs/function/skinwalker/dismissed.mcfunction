# Every second after its job: gone as soon as nobody looks
scoreboard players add @s mobs.wait 1
scoreboard players set #eye mobs.x 0
execute positioned ~ ~1.5 ~ as @a[distance=..64,gamemode=!spectator] run function mobs:skinwalker/eyes
execute if score #eye mobs.x matches 0 if score @s mobs.wait matches 3.. run return run function mobs:despawn/away
execute if score @s mobs.wait matches 25.. run function mobs:despawn/away
