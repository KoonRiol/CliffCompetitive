#> riol.cc:core/array/reverse/move
#
#
#

scoreboard players remove $Index Temporary 1
data modify storage riol_api: Input.Cache append from storage riol_api: Input.Array[-1]
data remove storage riol_api: Input.Array[-1]
execute if score $Index Temporary matches 1.. run function riol.cc:core/array/reverse/move