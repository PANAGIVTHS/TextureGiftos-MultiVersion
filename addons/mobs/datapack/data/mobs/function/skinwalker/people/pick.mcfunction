# Macro: {last}
$execute store result storage mobs: who.index int 1 run random value 0..$(last)
function mobs:skinwalker/people/take with storage mobs: who
