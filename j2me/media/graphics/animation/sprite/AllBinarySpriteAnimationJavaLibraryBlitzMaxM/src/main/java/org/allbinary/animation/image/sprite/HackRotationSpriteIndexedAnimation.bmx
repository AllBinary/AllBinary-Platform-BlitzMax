' Generated Code Do Not Modify
' package org.allbinary.animation.image.sprite
' juses RotationAnimation Sprite Image CircularIndexUtil AngleInfo AnimationBehavior Exception Graphics PrimitiveIntUtil

Type HackRotationSpriteIndexedAnimation Extends RotationAnimation
    Field sprite_t:Sprite
    Field image_HackRotationSpriteIndexedAnimation_t:Image
    

    Method jinit_HackRotationSpriteIndexedAnimation:HackRotationSpriteIndexedAnimation(sprite_l:Sprite, image_l:Image, angleInfo_l:AngleInfo, animationBehavior_l:AnimationBehavior)
        Self.jinit_RotationAnimation(angleInfo_l, CircularIndexUtil_S.createInstance(360 / JR.nzI(angleInfo_l.getAngleIncrementInfo().getAngleIncrement())), animationBehavior_l)
        Self.sprite_t = sprite_l
        Self.image_HackRotationSpriteIndexedAnimation_t = image_l
        Return Self
    End Method
    

    Method getAnimationSize:Int()
        Return Self.getSize()
    End Method
    

    Method paintFrame(g:Graphics, frame:Int, x:Int, y:Int)
        Self.setFrame(frame)
        Self.paintXY(g, x, y)
    End Method
    

    Method paintXY(g:Graphics, x:Int, y:Int)
        Self.sprite_t.setPosition(x, y)
        Self.paint(g)
    End Method
    

    Method paint(g:Graphics)
        Self.sprite_t.paint(g)
    End Method
    

    Method nextRotation()
        Self.sprite_t.nextFrame()
    End Method
    

    Method previousRotation()
        Self.sprite_t.prevFrame()
    End Method
    

    Method getSize:Int()
        Return Self.sprite_t.getRawFrameCount()
    End Method
    

    Method setFrame(frame:Int)
        Self.sprite_t.setFrame(frame)
    End Method
    

    Method getFrame:Int()
        Return Self.sprite_t.getFrame()
    End Method
    

    Method setSequence(sequence:Int[])
    End Method
    

    Method getSequence:Int[]()
        Return PrimitiveIntUtil_S.getArrayInstance()
    End Method
End Type

Type HackRotationSpriteIndexedAnimation_S
    Global jinst:HackRotationSpriteIndexedAnimation_S

    Function jc:HackRotationSpriteIndexedAnimation_S()
        If jinst = Null Then
            jinst = New HackRotationSpriteIndexedAnimation_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

