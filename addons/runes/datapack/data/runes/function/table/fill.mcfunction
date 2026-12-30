# This slot has no use right now
$execute if items block ~ ~ ~ container.$(slot) * run function runes:table/eject {slot:$(slot)}
$item replace block ~ ~ ~ container.$(slot) with $FILLER
