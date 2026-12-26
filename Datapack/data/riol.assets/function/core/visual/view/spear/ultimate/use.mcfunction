summon minecraft:text_display ~ ~2 ~ {billboard:"center",see_through:1b,alignment:"center",Tags:["damageDisplay"],text:[{"text":"📖 必殺技発動 📖",color:gold},{text:"\n「渦潮纏いし権能、深淵に」",color:aqua}]}
summon firework_rocket ~ ~1 ~ {Silent:1b,LifeTime:0,ShotAtAngle:0b,FireworksItem:{id:"minecraft:firework_rocket",count:1,components:{"minecraft:fireworks":{explosions:[{shape:"large_ball",colors:[I;5412863,14080767,14086143],fade_colors:[I;16777215]}]}}}}
tag @s add riol.cc.invincible
effect give @s resistance 1 4
schedule function riol.cc:core/return/invincible 2t replace