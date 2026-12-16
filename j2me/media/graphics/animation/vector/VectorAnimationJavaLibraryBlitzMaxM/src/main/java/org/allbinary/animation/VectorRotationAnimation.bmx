' Generated Code Do Not Modify
' package org.allbinary.animation
' juses VectorBaseRotationAnimation AngleInfo AngleFactory BasicColor AnimationBehavior Exception Angle Direction

Type VectorRotationAnimation Extends VectorBaseRotationAnimation
    

    Method jinit_VectorRotationAnimation:VectorRotationAnimation(currentPoints:Int[][][], basicColor_l:BasicColor, animationBehavior_l:AnimationBehavior)
        Self.jinit_VectorBaseRotationAnimation(AngleInfo_S.getInstance(JR.toShort(Int((AngleFactory_S.getInstance().TOTAL_ANGLE / JR.nzI(currentPoints.Length))))), currentPoints, basicColor_l, animationBehavior_l)
        Self.angleInfo_t.adjustAngle(Self.getFrame())
        Return Self
    End Method
    

    Method setFrameByDirection(direction_l:Direction)
        Local angle_l:Angle = Self.directionUtil_t.getFrameAngle(direction_l)
        Self.adjustFrameToAngle(angle_l)
    End Method
    

    Method setFrameToAngle(angle_l:Angle)
        Self.adjustFrameToAngle(angle_l)
    End Method
    

    Method setFrame(index:Int)
        Super.setFrame(index)
        Self.angleInfo_t.adjustAngle(Self.getFrame())
    End Method
    

    Method adjustFrame(newAngle:Int)
        Self.setFrame(Self.frameUtil_t.getFrameForAngle(newAngle, Self.angleInfo_t.getAngleIncrementInfo().getAngleIncrement()))
    End Method
    

    Method adjustFrameToAngle(newAngle:Angle)
        Self.adjustFrame(newAngle.getValue())
    End Method
End Type

Type VectorRotationAnimation_S
    Global jinst:VectorRotationAnimation_S

    Function jc:VectorRotationAnimation_S()
        If jinst = Null Then
            jinst = New VectorRotationAnimation_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

