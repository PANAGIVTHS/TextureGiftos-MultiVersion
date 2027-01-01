# As someone who faces it, at them. Is there something solid in between?
scoreboard players set #ray mobs.x 90
execute anchored eyes positioned ^ ^ ^ facing entity @e[type=mannequin,tag=mobs.looked_at,limit=1] eyes run function mobs:hollow/ray
