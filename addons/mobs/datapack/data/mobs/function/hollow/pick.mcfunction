# Whom does it follow? Rather somebody who is alone
tag @a[tag=mobs.followed] remove mobs.followed
execute as @a[gamemode=!creative,gamemode=!spectator,distance=..64] at @s unless entity @a[gamemode=!creative,gamemode=!spectator,distance=0.1..16] run tag @s add mobs.alone
tag @p[tag=mobs.alone,distance=..64] add mobs.followed
execute unless entity @a[tag=mobs.followed] run tag @p[gamemode=!creative,gamemode=!spectator,distance=..64] add mobs.followed
tag @a[tag=mobs.alone] remove mobs.alone
