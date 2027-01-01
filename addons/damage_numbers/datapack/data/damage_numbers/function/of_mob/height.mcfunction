# For other datapacks: execute as <mob> run function damage_numbers:of_mob/height {blocks:3.2}
# How high above its feet, for mobs that are not as tall as they look. 0 is the normal place above the eyes.
# The score damage_numbers.height, in hundredths of a block, does the same
$data modify storage damage_numbers: height set value $(blocks)d
execute store result score @s damage_numbers.height run data get storage damage_numbers: height 100
