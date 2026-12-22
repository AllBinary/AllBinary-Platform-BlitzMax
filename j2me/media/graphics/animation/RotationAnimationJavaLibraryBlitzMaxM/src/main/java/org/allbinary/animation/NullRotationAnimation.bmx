' Generated Code Do Not Modify
' package org.allbinary.animation
' juses RotationAnimation CircularIndexUtil AngleInfo AnimationBehavior AngleFactory Exception

Type NullRotationAnimation Extends RotationAnimation
    

    Method jinit_NullRotationAnimation:NullRotationAnimation(angleInfo_l:AngleInfo, circularIndexUtil_l:CircularIndexUtil, animationBehavior_l:AnimationBehavior)
        Self.jinit_RotationAnimation(angleInfo_l, circularIndexUtil_l, animationBehavior_l)
        Return Self
    End Method
    

    Method getAnimationSize:Int()
        Return 0
    End Method
End Type

Type NullRotationAnimation_S
    Global jinst:NullRotationAnimation_S

    Function jc:NullRotationAnimation_S()
        If jinst = Null Then
            jinst = New NullRotationAnimation_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function createTotalAngle:NullRotationAnimation(angleInfo_l:AngleInfo, totalAngle:Int, animationBehavior_l:AnimationBehavior)
        Return New NullRotationAnimation.jinit_NullRotationAnimation(angleInfo_l, CircularIndexUtil_S.createInstance(totalAngle / JR.nzI(angleInfo_l.getAngleIncrementInfo().getAngleIncrement())), animationBehavior_l)
    End Function
    

    Function createQuarter:NullRotationAnimation(animationBehavior_l:AnimationBehavior)
        Local jhaN67970:AngleInfo = AngleInfo_S.getInstance(AngleFactory_S.getInstance().QUARTER_TOTAL_ANGLE); Return New NullRotationAnimation.jinit_NullRotationAnimation(jhaN67970, CircularIndexUtil_S.createInstance(4), animationBehavior_l)
    End Function
End Type

