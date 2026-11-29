' Generated Code Do Not Modify
' package org.allbinary.game.layer.hud.basic
' juses HealthGraphic Image ImageCacheFactory AnimationInterface HealthInterface Exception Anchor Graphics

Type ImageHealthGraphic Extends HealthGraphic
    Field image_ImageHealthGraphic:Image[]
    

    Method jinit_ImageHealthGraphic:ImageHealthGraphic(animationInterface_l:AnimationInterface, healthInterface_l:HealthInterface, location:Int, direction:Int)
        Self.jinit_HealthGraphic(animationInterface_l, healthInterface_l, location, direction)
        Self.image_ImageHealthGraphic = New Image[Self.healthInterface.getMaxHealth()]
        Local imageCacheFactory_l:ImageCacheFactory = ImageCacheFactory_S.getInstance()
        If 1 Then
            Local numOfHealth:Int = 0
            #jl1
            While numOfHealth <= Self.max
            Self.image_ImageHealthGraphic[numOfHealth] = imageCacheFactory_l.get(Self, numOfHealth + (1 * 10), 10)
                numOfHealth :+ 1
            Wend
        End If
        If 1 Then
            Local numOfHealth:Int = 0
            #jl2
            While numOfHealth <= Self.max
            If 1 Then
                Local index:Int = 0
                #jl3
                While index < numOfHealth
                Self.animationInterface.paint(Self.image_ImageHealthGraphic[numOfHealth].getGraphics(), numOfHealth * 10, 0)
                    index :+ 1
                Wend
            End If
                numOfHealth :+ 1
            Wend
        End If
        Return Self
    End Method
    

    Method paint(graphics_l:Graphics)
        graphics_l.drawImage(Self.image_ImageHealthGraphic[Self.max], Self.x, Self.y, Anchor_S.jc().TOP_LEFT)
    End Method
End Type

Type ImageHealthGraphic_S
    Global jinst:ImageHealthGraphic_S

    Function jc:ImageHealthGraphic_S()
        If jinst = Null Then
            jinst = New ImageHealthGraphic_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

