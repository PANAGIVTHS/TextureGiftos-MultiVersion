# You looked back at it. Its hand comes through the glass, and then the rest of it
execute if function mobs:hollow/climb/window run return run tag @s add mobs.angry
# The glass holds: nothing breaks here (mob_griefing)
execute unless entity @s[tag=mobs.up] run function mobs:hollow/window/slam
