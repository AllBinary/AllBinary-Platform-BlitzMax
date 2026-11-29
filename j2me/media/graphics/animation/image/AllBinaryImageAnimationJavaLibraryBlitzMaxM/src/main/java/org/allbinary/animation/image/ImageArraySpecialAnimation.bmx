' Generated Code Do Not Modify
' package org.allbinary.animation.image
' juses ImageArrayAnimation SpecialAnimationInterface TimeDelayHelper Image AnimationBehavior Exception GameTickTimeDelayHelperFactory DisplayInfoSingleton Graphics

Type ImageArraySpecialAnimation Extends ImageArrayAnimation Implements SpecialAnimationInterface
    Field timeDelayHelper_ImageArraySpecialAnimation_t:TimeDelayHelper
    Field loopCount_ImageArraySpecialAnimation:Int
    Field loopCountTotal_ImageArraySpecialAnimation:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ImageArraySpecialAnimation()
        Self.timeDelayHelper_ImageArraySpecialAnimation_t = New TimeDelayHelper.jinit_TimeDelayHelper(270)
        Self.loopCount_ImageArraySpecialAnimation = 0
        Self.loopCountTotal_ImageArraySpecialAnimation = 1
    End Method
    

    Method jinit_ImageArraySpecialAnimation:ImageArraySpecialAnimation(imageArray:Image[], animationBehavior_l:AnimationBehavior)
        Self.jinit_ImageArrayAnimation(imageArray, animationBehavior_l)
        Self.jfields_ImageArraySpecialAnimation()
        Self.reset()
        Return Self
    End Method
    

    Method getLoopCount:Int()
        Return Self.loopCount_ImageArraySpecialAnimation
    End Method
    

    Method setLastFrame()
        Self.circularIndexUtil_t.setIndex(Self.circularIndexUtil_t.getSize() - 1)
    End Method
    

    Method reset()
        Self.setFrame(Self.getSize() - 1)
        Self.loopCount_ImageArraySpecialAnimation = 0
    End Method
    

    Method nextFrame()
        If Self.getFrame() > 0 Then
            If Self.timeDelayHelper_ImageArraySpecialAnimation_t.isTime(GameTickTimeDelayHelperFactory_S.getInstance().startTime) Then
                Self.previousFrame()
                If Self.getFrame() = 0 Then
                    Self.loopCount_ImageArraySpecialAnimation :+ 1
                End If
            End If
        End If
    End Method
    

    Method isComplete:Int()
        If (Self.loopCount_ImageArraySpecialAnimation < Self.loopCountTotal_ImageArraySpecialAnimation) Or (Self.getFrame() <> 0) Then
            Return False
        Else
            Return True
        End If
        Return False
    End Method
    

    Method paintXY(graphics_l:Graphics, x:Int, y:Int)
        x = DisplayInfoSingleton_S.getInstance().getLastHalfWidth() - (Self.getImage(Self.circularIndexUtil_t.getIndex()).getWidth() Sar 1)
        y = 5
        Super.paintXY(graphics_l, x, y)
    End Method
End Type

Type ImageArraySpecialAnimation_S
    Global jinst:ImageArraySpecialAnimation_S

    Function jc:ImageArraySpecialAnimation_S()
        If jinst = Null Then
            jinst = New ImageArraySpecialAnimation_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

