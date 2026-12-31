# Runs as a new marker: where the player looks, times 500, as the way that mobs are pushed
execute rotated as @a[tag=runes.me,limit=1] rotated ~ 0 positioned 0.0 0.0 0.0 run tp @s ^ ^ ^1
execute store result score #push_x dragonslayer run data get entity @s Pos[0] 500
execute store result score #push_z dragonslayer run data get entity @s Pos[2] 500
kill @s
