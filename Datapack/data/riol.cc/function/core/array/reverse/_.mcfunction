#> riol.cc:core/array/reverse/_
#
#
#
#

execute store result score $Index Temporary if data storage riol_api: Input.Array[]
function riol.cc:core/array/reverse/move
data modify storage riol_api: Output.Array set from storage riol_api: Input.Cache
data remove storage riol_api: Input
scoreboard players reset $Index Temporary