# In the opening: how far below it is the ground outside?
scoreboard players set #ground mobs.x -1
execute rotated as @n[type=marker,tag=mobs.hole] unless block ^ ^-3 ^-2 #mobs:open run scoreboard players set #ground mobs.x 2
execute rotated as @n[type=marker,tag=mobs.hole] unless block ^ ^-2 ^-2 #mobs:open run scoreboard players set #ground mobs.x 1
execute rotated as @n[type=marker,tag=mobs.hole] unless block ^ ^-1 ^-2 #mobs:open run scoreboard players set #ground mobs.x 0
