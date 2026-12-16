' Generated Code Do Not Modify
' package org.allbinary.animation.image.sprite
' juses HackRotationSpriteIndexedAnimation AngleInfo AngleFactory Sprite Image AnimationBehavior Angle Direction

Type AllBinarySpriteRotationAnimation Extends HackRotationSpriteIndexedAnimation
    

    Method jinit_AllBinarySpriteRotationAnimation:AllBinarySpriteRotationAnimation(sprite_l:Sprite, image_l:Image, animationBehavior_l:AnimationBehavior)
        Self.jinit_HackRotationSpriteIndexedAnimation(sprite_l, image_l, AngleInfo_S.getInstance(JR.toShort(Int((AngleFactory_S.getInstance().TOTAL_ANGLE / JR.nzI(sprite_l.getRawFrameCount()))))), animationBehavior_l)
        Self.angleInfo_t.adjustAngle(Self.sprite_t.getFrame())
        Return Self
    End Method
    

    Method nextRotation()
        Self.sprite_t.nextFrame()
        Self.angleInfo_t.adjustAngle(Self.sprite_t.getFrame())
    End Method
    

    Method previousRotation()
        Self.sprite_t.prevFrame()
        Self.angleInfo_t.adjustAngle(Self.sprite_t.getFrame())
    End Method
    

    Method setFrameByDirection(direction_l:Direction)
        Local angle_l:Angle = Self.directionUtil_t.getFrameAngle(direction_l)
        Self.adjustFrameToAngle(angle_l)
    End Method
    

    Method setFrameToAngle(angle_l:Angle)
        Self.adjustFrameToAngle(angle_l)
    End Method
    

    Method setFrame(index:Int)
        Self.sprite_t.setFrame(index)
        Self.angleInfo_t.adjustAngle(Self.getFrame())
    End Method
    

    Method adjustFrameToAngle(angle_l:Angle)
        Self.adjustFrame(angle_l.getValue())
    End Method
    

    Method adjustFrame(angle_l:Int)
        Self.setFrame(Self.frameUtil_t.getFrameForAngle(angle_l, Self.angleInfo_t.getAngleIncrementInfo().getAngleIncrement()))
    End Method
End Type

Type AllBinarySpriteRotationAnimation_S
    Global jinst:AllBinarySpriteRotationAnimation_S

    Function jc:AllBinarySpriteRotationAnimation_S()
        If jinst = Null Then
            jinst = New AllBinarySpriteRotationAnimation_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

