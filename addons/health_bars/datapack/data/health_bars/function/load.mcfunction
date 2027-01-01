# Health of a mob at the last look, times 10
scoreboard objectives add health_bars.health dummy
# Length of the red part, and of the red and white parts together. A full bar is 48.
scoreboard objectives add health_bars.red dummy
scoreboard objectives add health_bars.white dummy
# Ticks since the mob was last hurt
scoreboard objectives add health_bars.time dummy
# Links a bar to its mob, and the last tick the mob moved it
scoreboard objectives add health_bars.id dummy
scoreboard objectives add health_bars.seen dummy
# How high above its feet the bar of a mob is, in hundredths of a block. Other datapacks can set it, see of_mob/height
scoreboard objectives add health_bars.height dummy
# Everything else, such as #now
scoreboard objectives add health_bars dummy
scoreboard players set #4 health_bars 4
scoreboard players set #48 health_bars 48
$PIECES
