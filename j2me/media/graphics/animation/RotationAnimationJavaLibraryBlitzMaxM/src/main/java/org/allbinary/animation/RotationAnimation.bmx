' Generated Code Do Not Modify
' package org.allbinary.animation
' juses IndexedAnimation RotationAnimationInterface FrameUtil DirectionUtil AngleInfo CircularIndexUtil AnimationBehavior Angle Direction StringMaker

Type RotationAnimation Extends IndexedAnimation Implements RotationAnimationInterface
    Field frameUtil_t:FrameUtil
    Field directionUtil_t:DirectionUtil
    Field angleInfo_t:AngleInfo
    Field circularIndexUtil_t:CircularIndexUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_RotationAnimation()
        Self.frameUtil_t = FrameUtil_S.getInstance()
        Self.directionUtil_t = DirectionUtil_S.getInstance()
    End Method
    

    Method jinit_RotationAnimation:RotationAnimation(angleInfo_l:AngleInfo, circularIndexUtil_l:CircularIndexUtil, animationBehavior_l:AnimationBehavior)
        Self.jinit_IndexedAnimation(animationBehavior_l)
        Self.jfields_RotationAnimation()
        Self.angleInfo_t = angleInfo_l
        Self.circularIndexUtil_t = circularIndexUtil_l
        Return Self
    End Method
    

    Method nextRotationX()
    End Method
    

    Method previousRotationX()
    End Method
    

    Method nextRotation()
        Self.angleInfo_t.adjustAngle(Self.circularIndexUtil_t.next_())
    End Method
    

    Method previousRotation()
        Self.angleInfo_t.adjustAngle(Self.circularIndexUtil_t.previous())
    End Method
    

    Method nextRotationZ()
    End Method
    

    Method previousRotationZ()
    End Method
    

    Method setFrame(index:Int)
        Self.circularIndexUtil_t.setIndex(index)
        Local newFrame:Int = Self.circularIndexUtil_t.getIndex()
        Self.angleInfo_t.adjustAngle(newFrame)
    End Method
    

    Method setFrameByDirection(direction_l:Direction)
        Local angle_l:Angle = Self.directionUtil_t.getFrameAngle(direction_l)
        Self.adjustFrameToAngle(angle_l)
    End Method
    

    Method setFrameToAngle(angle_l:Angle)
        Self.adjustFrameToAngle(angle_l)
    End Method
    

    Method adjustFrameToAngle(angle_l:Angle)
        Self.adjustFrame(angle_l.getValue())
    End Method
    

    Method adjustFrame(angle_l:Int)
        Self.setFrame(Self.frameUtil_t.getFrameForAngle(angle_l, Self.angleInfo_t.getAngleIncrementInfo().getAngleIncrement()))
    End Method
    

    Method getFrame:Int()
        Return Self.circularIndexUtil_t.getIndex()
    End Method
    

    Method getSize:Int()
        Return Self.circularIndexUtil_t.getSize()
    End Method
    

    Method getAngleInfoP:AngleInfo()
        Return Self.angleInfo_t
    End Method
    

    Method toString:String()
        Return New StringMaker.jinit_StringMaker().append(Super.toString()).append("circularIndexUtil: ").append(Self.circularIndexUtil_t.toString()).append("angleInfo: ").append(Self.angleInfo_t.toString()).toString()
    End Method
End Type

Type RotationAnimation_S
    Global jinst:RotationAnimation_S

    Function jc:RotationAnimation_S()
        If jinst = Null Then
            jinst = New RotationAnimation_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

