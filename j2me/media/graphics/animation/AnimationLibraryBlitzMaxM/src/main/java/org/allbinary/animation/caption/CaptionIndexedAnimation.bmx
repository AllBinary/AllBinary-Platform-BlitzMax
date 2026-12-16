' Generated Code Do Not Modify
' package org.allbinary.animation.caption
' juses IndexedAnimation Animation AllBinaryEventObject TimeDelayHelper Player AnimationBehavior Exception GameTickTimeDelayHelperFactory AnimationEventHandler PrimitiveIntUtil Graphics

Type CaptionIndexedAnimation Extends IndexedAnimation
    Field animationInterface_CaptionIndexedAnimation:Animation
    Field movieIndexedAnimationInterface_CaptionIndexedAnimation:IndexedAnimation
    Field captionDx_CaptionIndexedAnimation:Int
    Field captionDy_CaptionIndexedAnimation:Int
    Field dx_CaptionIndexedAnimation:Int
    Field dy_CaptionIndexedAnimation:Int
    Field time_CaptionIndexedAnimation:Int
    Field END_EVENT_CaptionIndexedAnimation:AllBinaryEventObject
    Field timeDelayHelper_CaptionIndexedAnimation_t:TimeDelayHelper
    Field player_CaptionIndexedAnimation_t:Player
    

    Method jinit_CaptionIndexedAnimation:CaptionIndexedAnimation(animationInterface:Animation, movieIndexedAnimationInterface:IndexedAnimation, player_l:Player, captionDx:Int, captionDy:Int, dx:Int, dy:Int, time:Int, animationBehavior_l:AnimationBehavior)
        Self.jinit_IndexedAnimation(animationBehavior_l)
        Self.animationInterface_CaptionIndexedAnimation = animationInterface
        Self.movieIndexedAnimationInterface_CaptionIndexedAnimation = movieIndexedAnimationInterface
        Self.captionDx_CaptionIndexedAnimation = captionDx
        Self.captionDy_CaptionIndexedAnimation = captionDy
        Self.dx_CaptionIndexedAnimation = dx
        Self.dy_CaptionIndexedAnimation = dy
        Self.time_CaptionIndexedAnimation = time
        Self.END_EVENT_CaptionIndexedAnimation = New AllBinaryEventObject.jinit_AllBinaryEventObject(Self)
        Local timePerFrame:Int = Self.time_CaptionIndexedAnimation / JR.nzI(Self.getSize())
        Self.timeDelayHelper_CaptionIndexedAnimation_t = New TimeDelayHelper.jinit_TimeDelayHelper(timePerFrame)
        Self.player_CaptionIndexedAnimation_t = player_l
        Self.player_CaptionIndexedAnimation_t.start()
        Return Self
    End Method
    

    Method nextFrame()
        If Self.timeDelayHelper_CaptionIndexedAnimation_t.isTime(GameTickTimeDelayHelperFactory_S.getInstance().startTime) Then
            Self.movieIndexedAnimationInterface_CaptionIndexedAnimation.nextFrame()
        End If
        If Self.isLastFrame() Then
            AnimationEventHandler_S.getInstance().fireEvent(Self.END_EVENT_CaptionIndexedAnimation)
        End If
    End Method
    

    Method isLastFrame:Int()
        If Self.movieIndexedAnimationInterface_CaptionIndexedAnimation.getFrame() = (Self.getSize() - 1) Then
            Return True
        Else
            Return False
        End If
        Return False
    End Method
    

    Method previousFrame()
        Self.movieIndexedAnimationInterface_CaptionIndexedAnimation.previousFrame()
    End Method
    

    Method setFrame(index:Int)
        Self.movieIndexedAnimationInterface_CaptionIndexedAnimation.setFrame(index)
    End Method
    

    Method getFrame:Int()
        Return Self.movieIndexedAnimationInterface_CaptionIndexedAnimation.getFrame()
    End Method
    

    Method getSize:Int()
        Return Self.movieIndexedAnimationInterface_CaptionIndexedAnimation.getSize()
    End Method
    

    Method setSequence(sequence:Int[])
    End Method
    

    Method getSequence:Int[]()
        Return PrimitiveIntUtil_S.getArrayInstance()
    End Method
    

    Method paintXY(graphics_l:Graphics, x:Int, y:Int)
        Self.animationInterface_CaptionIndexedAnimation.paintXY(graphics_l, x + Self.captionDx_CaptionIndexedAnimation, y + Self.captionDy_CaptionIndexedAnimation)
        Self.movieIndexedAnimationInterface_CaptionIndexedAnimation.paintXY(graphics_l, (x + Self.captionDx_CaptionIndexedAnimation) + Self.dx_CaptionIndexedAnimation, (y + Self.captionDy_CaptionIndexedAnimation) + Self.dy_CaptionIndexedAnimation)
    End Method
    

    Method paintThreedXYZ(graphics_l:Graphics, x:Int, y:Int, z:Int)
        Self.animationInterface_CaptionIndexedAnimation.paintThreedXYZ(graphics_l, x + Self.captionDx_CaptionIndexedAnimation, y + Self.captionDy_CaptionIndexedAnimation, z)
        Self.movieIndexedAnimationInterface_CaptionIndexedAnimation.paintThreedXYZ(graphics_l, (x + Self.captionDx_CaptionIndexedAnimation) + Self.dx_CaptionIndexedAnimation, (y + Self.captionDy_CaptionIndexedAnimation) + Self.dy_CaptionIndexedAnimation, z)
    End Method
End Type

Type CaptionIndexedAnimation_S
    Global jinst:CaptionIndexedAnimation_S

    Function jc:CaptionIndexedAnimation_S()
        If jinst = Null Then
            jinst = New CaptionIndexedAnimation_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

