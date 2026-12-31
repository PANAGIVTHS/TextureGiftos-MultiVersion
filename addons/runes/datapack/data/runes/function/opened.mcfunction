# Minecraft only loads this function if it knows our damage types. It learns them when a world
# is opened, not with /reload.
execute if entity @s[tag=runes.never] run damage @s 0 runes:crit
return 1
