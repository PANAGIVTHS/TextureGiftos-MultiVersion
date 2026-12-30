$data modify storage runes: wild.rune.$(stat) set value -$(value)
$data modify storage runes: wild.lore append value {"text":"-$(value)% $(label)","color":"#FF8A8A","italic":false}
