execute as @e[type=minecraft:item_display,tag=dragonslayer.cut] run function dragonslayer:cut/next
# Swords from before the last change of the tooltip
execute as @a if items entity @s weapon.mainhand *[custom_data~{dragonslayer:{}}] unless items entity @s weapon.mainhand *[custom_data~{dragonslayer_tooltip:$TOOLTIP_VERSION}] run function dragonslayer:upgrade
