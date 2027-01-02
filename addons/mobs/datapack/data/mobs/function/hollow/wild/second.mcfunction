# Every second, as one that came by itself: whoever it belongs to remembers how much health it has left
scoreboard players operation #id mobs.id = @s mobs.id
execute store result score #hp mobs.x run data get entity @s Health 10
scoreboard players set #whose mobs.x 0
execute as @a[distance=..256] if score @s mobs.mine = #id mobs.id run scoreboard players set #whose mobs.x 1
execute as @a[distance=..256] if score @s mobs.mine = #id mobs.id run scoreboard players operation @s mobs.mine_hp = #hp mobs.x
execute if score #whose mobs.x matches 1 run return 0
# Its people moved on, and it followed them. This is only the place where it was
execute if entity @s[tag=mobs.angry] run return 0
execute if entity @a[distance=..256,scores={mobs.mine=1..}] unless entity @a[distance=..40] run function mobs:despawn/away
