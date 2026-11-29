' Generated Code Do Not Modify
' package org.allbinary.game.layer
' juses SpriteFactoryInterface LogUtil Sprite Image

Type SpriteFactory Extends JObject Implements SpriteFactoryInterface
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_SpriteFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method

    Method jinit_SpriteFactory:SpriteFactory()
        Self.jfields_SpriteFactory()
        Return Self
    End Method
    

    Method createSprite:Sprite(image_l:Image, frameWidth:Int, frameHeight:Int)
        Return New Sprite.jinit_Sprite(image_l, frameWidth, frameHeight, image_l.getWidth() / frameWidth, image_l.getHeight() / frameHeight)
    End Method
End Type

Type SpriteFactory_S
    Global jinst:SpriteFactory_S
    Field instance:SpriteFactory

    Function jc:SpriteFactory_S()
        If jinst = Null Then
            jinst = New SpriteFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New SpriteFactory.jinit_SpriteFactory()
    End Method
    

    Function getInstance:SpriteFactory()
        Return SpriteFactory_S.jc().instance
    End Function
End Type

