execute store result score $Health Temporary run data get entity @s Health 100
execute store result score $Max_Health Temporary run attribute @s max_health get 100
execute on passengers run scoreboard players operation $Damage Temporary = @s Debug.Damage
scoreboard players operation $Max_Health Temporary -= $Health Temporary
scoreboard players operation $Now_Damage Temporary = $Max_Health Temporary
execute if score $Damage Temporary = $Now_Damage Temporary run scoreboard players add @s Debug.Damage 1
execute unless score $Damage Temporary = $Now_Damage Temporary run scoreboard players reset @s Debug.Damage
execute on passengers run scoreboard players operation @s Debug.Damage = $Now_Damage Temporary
execute if score @s Debug.Damage matches 60.. run effect give @s instant_damage 10 5 true
execute if score @s Debug.Damage matches 60.. run scoreboard players reset @s Debug.Damage
execute store result storage debug: Tmp.value int 1 run scoreboard players get $Now_Damage Temporary
#title Hime_cat title [{"nbt":"Tmp.value",storage:"debug:"}]
execute on passengers run data modify entity @s text.extra[-1].text set string storage debug: Tmp.value
scoreboard players reset $Health Temporary
scoreboard players reset $Max_Health Temporary
scoreboard players reset $Damage Temporary
scoreboard players reset $Now_Damage Temporary
data remove storage debug: Tmp