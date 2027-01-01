# As the first part of a model whose troll is dead: the parts stay here and fall over
execute unless entity @s[tag=mobs.dying] run function mobs:troll/die
scoreboard players operation #id mobs.id = @s mobs.id
function mobs:troll/anim/death/tick
