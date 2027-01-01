# As one that appeared by itself, with nobody around: it makes room for others
execute unless entity @a[distance=..96] run return run function mobs:despawn/away
execute if entity @s[tag=mobs.boss] run return 0
execute unless entity @a[distance=..40] if predicate {condition:"random_chance",type:"random_chance",chance:0.012} run function mobs:despawn/away
