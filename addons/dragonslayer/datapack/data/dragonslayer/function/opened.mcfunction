# Minecraft only loads this function if it knows our damage type. It learns it when a world is
# opened, not with /reload.
execute if entity @s[tag=dragonslayer.never] run damage @s 0 dragonslayer:wide_cut
return 1
