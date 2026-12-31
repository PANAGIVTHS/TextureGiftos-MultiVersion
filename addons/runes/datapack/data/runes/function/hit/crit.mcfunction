$damage @s $(amount) runes:crit by @a[tag=runes.me,limit=1]
# Colors the damage number, if that addon is there
tag @s add damage_numbers.crit
particle minecraft:crit ~ ~1 ~ 0.3 0.4 0.3 0.4 12
playsound minecraft:entity.player.attack.crit player @a ~ ~ ~ 1 1.1
