# The recipe gives a blank one
clear @s *[custom_data~{wild_rune:"new"}] 1
function runes:wild/new
execute if items entity @s container.* *[custom_data~{wild_rune:"new"}] run function runes:wild/crafted
