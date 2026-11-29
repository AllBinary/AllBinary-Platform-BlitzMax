' Generated Code Do Not Modify
' package org.allbinary.animation
' juses VectorAnimation TimeDelayHelper BasicColor AnimationBehavior GameTickTimeDelayHelperFactory

Type TimedVectorAnimation Extends VectorAnimation
    Field timeElapsedHelper_TimedVectorAnimation:TimeDelayHelper

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_TimedVectorAnimation()
        Self.timeElapsedHelper_TimedVectorAnimation = New TimeDelayHelper.jinit_TimeDelayHelper(200)
    End Method
    

    Method jinit_TimedVectorAnimation:TimedVectorAnimation(currentPoints:Int[][][], basicColor_l:BasicColor, animationBehavior_l:AnimationBehavior)
        Self.jinit_VectorAnimation(currentPoints, basicColor_l, animationBehavior_l)
        Self.jfields_TimedVectorAnimation()
        Return Self
    End Method
    

    Method nextFrame()
        If Self.timeElapsedHelper_TimedVectorAnimation.isTime(GameTickTimeDelayHelperFactory_S.getInstance().startTime) Then
            Super.nextFrame()
        End If
    End Method
End Type

Type TimedVectorAnimation_S
    Global jinst:TimedVectorAnimation_S

    Function jc:TimedVectorAnimation_S()
        If jinst = Null Then
            jinst = New TimedVectorAnimation_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

