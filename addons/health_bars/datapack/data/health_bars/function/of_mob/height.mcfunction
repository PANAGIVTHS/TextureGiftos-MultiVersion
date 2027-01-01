# For other datapacks: execute as <mob> run function health_bars:of_mob/height {blocks:3.2}
# How high above its feet, for mobs that are not as tall as they look. 0 is the normal place above the eyes.
# The score health_bars.height, in hundredths of a block, does the same
$data modify storage health_bars: height set value $(blocks)d
execute store result score @s health_bars.height run data get storage health_bars: height 100
