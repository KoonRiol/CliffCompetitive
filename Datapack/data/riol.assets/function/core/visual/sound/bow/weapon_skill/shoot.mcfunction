playsound minecraft:entity.arrow.shoot master @a ~ ~ ~ 1 1 0
playsound minecraft:entity.wind_charge.wind_burst master @a ~ ~ ~ 0.8 1.5 0
execute if entity @e[tag=riol.cc.target] run playsound minecraft:entity.arrow.hit_player master @s ~ ~ ~ 1 1 1
execute if score $extraCharge Temporary matches 5.. run playsound minecraft:item.totem.use master @a ~ ~ ~ 0.2 2 0