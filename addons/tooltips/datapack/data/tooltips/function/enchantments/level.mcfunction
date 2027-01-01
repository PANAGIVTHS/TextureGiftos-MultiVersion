$execute if score #level tooltips matches ..$MAX_NUMERAL run return run data modify storage tooltips: this merge from storage tooltips: numerals[$(number)]
$data modify storage tooltips: this.level set value " $(number)"
data modify storage tooltips: this.level_width set value $DIGIT_TWO
execute if score #level tooltips matches 100.. run data modify storage tooltips: this.level_width set value $DIGIT_THREE
