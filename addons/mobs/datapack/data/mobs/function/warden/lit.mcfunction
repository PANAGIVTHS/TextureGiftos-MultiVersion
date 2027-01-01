# As a player, at them: only with nothing in between
execute facing entity @n[type=mannequin,tag=mobs.warden] eyes unless block ^ ^1.4 ^1 #mobs:open run return 0
execute facing entity @n[type=mannequin,tag=mobs.warden] eyes unless block ^ ^1.4 ^2 #mobs:open run return 0
execute facing entity @n[type=mannequin,tag=mobs.warden] eyes unless block ^ ^1.4 ^3 #mobs:open run return 0
damage @s $WARDEN_LIGHT minecraft:magic by @n[type=mannequin,tag=mobs.warden]
effect give @s glowing 4 0 true
effect give @s weakness 4 0 true
particle minecraft:soul_fire_flame ~ ~1 ~ 0.3 0.5 0.3 0.03 10
execute facing entity @n[type=mannequin,tag=mobs.warden] eyes run particle minecraft:happy_villager ^ ^1.4 ^2 0.1 0.1 0.8 0 5
