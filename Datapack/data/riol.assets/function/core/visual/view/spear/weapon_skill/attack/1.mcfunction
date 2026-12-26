# [ImportKey]: NobwRALgngDgpmAXGANgSwHYIDRgK55oAmSYARgEwDMRAbAIwDGVAtACxn0Ds7AhrRRYAOIkQCcLAGYVJXRrV5E4AVkYAGMLgy8AtgmSAt3wAEFTWBi8ATroDOScIwD2eDBCRDcky4532wAN14UPH1wAA8kFipcKCR6AF943AhHP0Dg0LAIxGiwWMQEpLBHSUkbODdENVwyOAAvNDhLSIoAOg8wNBsAIXrGywBRAEc8IJQoAGULRjgSREkg8sSAXSA_3
# 線 2
particle minecraft:falling_water ^-3 ^ ^1 0 0 0 1 10 force
particle minecraft:falling_water ^-2.14286 ^ ^1.68571 0 0 0 1 10 force
particle minecraft:falling_water ^-1.28571 ^ ^2.14286 0 0 0 1 10 force
particle minecraft:falling_water ^-0.42857 ^ ^2.37143 0 0 0 1 10 force
particle minecraft:falling_water ^0.42857 ^ ^2.37143 0 0 0 1 10 force
particle minecraft:falling_water ^1.28571 ^ ^2.14286 0 0 0 1 10 force
particle minecraft:falling_water ^2.14286 ^ ^1.68571 0 0 0 1 10 force
particle minecraft:falling_water ^3 ^ ^1 0 0 0 1 10 force
execute positioned ^ ^ ^3 run particle minecraft:dust{color:[0.5,0.5,1],scale:1} ^ ^ ^ 4 4 4 1 150 force
execute positioned ^ ^ ^3 run particle minecraft:falling_water ^ ^ ^ 4 4 4 1 150 force
execute positioned ^ ^ ^ run function riol.assets:core/visual/view/spear/weapon_skill/attack/2
execute positioned ^ ^0.5 ^ run function riol.assets:core/visual/view/spear/weapon_skill/attack/2
execute positioned ^ ^-0.5 ^ run function riol.assets:core/visual/view/spear/weapon_skill/attack/2