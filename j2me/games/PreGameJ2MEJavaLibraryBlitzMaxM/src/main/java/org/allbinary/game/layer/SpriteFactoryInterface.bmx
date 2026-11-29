' Generated Code Do Not Modify
' package org.allbinary.game.layer
' juses Sprite Image

Interface SpriteFactoryInterface
    Method createSprite:Sprite(image_l:Image, frameWidth:Int, frameHeight:Int)
End Interface

Type SpriteFactoryInterface_S
    Global jinst:SpriteFactoryInterface_S

    Function jc:SpriteFactoryInterface_S()
        If jinst = Null Then
            jinst = New SpriteFactoryInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

