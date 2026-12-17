#> riol.cc:core/custom_effect/owner_check/success
#
#
#
# @within function riol.cc:core/custom_effect/owner_check/_

scoreboard players set $Owner_check Temporary 1
$execute store result score $duration Temporary run data get storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].CustomEffects[{name:"$(name)",owner:$(owner),stackable:0b}].duration._ 1
execute store result score $duration2 Temporary run data get storage riol_api: CustomEffects.Argument.duration._ 1
scoreboard players operation $duration Temporary > $duration2 Temporary
$execute store result storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].CustomEffects[{name:"$(name)",owner:$(owner),stackable:0b}].duration._ int 1 run scoreboard players get $duration Temporary
scoreboard players reset $duration
scoreboard players reset $duration2