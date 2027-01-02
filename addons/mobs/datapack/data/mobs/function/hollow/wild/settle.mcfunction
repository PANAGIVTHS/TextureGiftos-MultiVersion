# As the new one. It is the same that they met before: what they took from it is still gone
function mobs:hollow/tough
execute if entity @a[tag=mobs.asks,scores={mobs.mine_hp=1..5999}] store result entity @s Health float 0.1 run scoreboard players get @a[tag=mobs.asks,limit=1] mobs.mine_hp
scoreboard players operation @a[tag=mobs.group] mobs.mine = @s mobs.id
scoreboard players operation @a[tag=mobs.group] mobs.mine_x = @s mobs.home_x
scoreboard players operation @a[tag=mobs.group] mobs.mine_z = @s mobs.home_z
