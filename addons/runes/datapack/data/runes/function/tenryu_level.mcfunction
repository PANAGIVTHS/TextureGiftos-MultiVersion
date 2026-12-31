# Ready-made base stats for Tenryu, from 1 (normal) to $LAST_LEVEL: /function runes:tenryu_level {level:3}
$execute unless data storage runes: levels[$(level)].drawn run return run tellraw @s {"text":"Levels go from 1 to $LAST_LEVEL.","color":"red"}
data remove storage runes: changed.tenryu_drawn
data remove storage runes: changed.tenryu_sealed
$data modify storage runes: changed.tenryu_drawn set from storage runes: levels[$(level)].drawn
$data modify storage runes: changed.tenryu_sealed set from storage runes: levels[$(level)].sealed
function runes:admin/apply
$tellraw @s "Tenryu is now level $(level)."
