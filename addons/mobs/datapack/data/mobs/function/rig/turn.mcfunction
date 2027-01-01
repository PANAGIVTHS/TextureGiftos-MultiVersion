# As a part. The rotation is where the mob looks: the head turns there at once, the rest comes after it
execute if entity @s[tag=mobs.head] run return run rotate @s ~ 0
execute positioned as @s positioned ^ ^ ^-1 rotated as @s positioned ^ ^ ^-3 facing entity @s feet run rotate @s ~ 0
