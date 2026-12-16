' Generated Code Do Not Modify
' package org.allbinary.math
' juses JInteger AngleFactory SmallIntegerSingletonFactory FrameUtil StringMaker

Type AngleIncrementInfo Extends JObject
    Field angleIncrement_AngleIncrementInfo:Int
    Field DOWN_FRAME:JInteger
    Field UP_FRAME:JInteger
    Field LEFT_FRAME:JInteger
    Field RIGHT_FRAME:JInteger
    Field frameUtil_AngleIncrementInfo_t:FrameUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AngleIncrementInfo()
        Self.frameUtil_AngleIncrementInfo_t = FrameUtil_S.getInstance()
    End Method
    

    Method jinit_AngleIncrementInfo:AngleIncrementInfo(angleIncrement:Int)
        Self.jfields_AngleIncrementInfo()
        Self.angleIncrement_AngleIncrementInfo = angleIncrement
        Local angleFactory_l:AngleFactory = AngleFactory_S.getInstance()
        Local smallIntegerSingletonFactory_l:SmallIntegerSingletonFactory = SmallIntegerSingletonFactory_S.getInstance()
        Self.DOWN_FRAME = JR.boxInteger(smallIntegerSingletonFactory_l.getAt(angleFactory_l.DOWN.getValue() / JR.nzI(Self.angleIncrement_AngleIncrementInfo)))
        Self.UP_FRAME = JR.boxInteger(smallIntegerSingletonFactory_l.getAt(angleFactory_l.UP.getValue()))
        Self.LEFT_FRAME = JR.boxInteger(smallIntegerSingletonFactory_l.getAt(angleFactory_l.LEFT.getValue() / JR.nzI(Self.angleIncrement_AngleIncrementInfo)))
        Self.RIGHT_FRAME = JR.boxInteger(smallIntegerSingletonFactory_l.getAt(angleFactory_l.RIGHT.getValue() / JR.nzI(Self.angleIncrement_AngleIncrementInfo)))
        Return Self
    End Method
    

    Method getFrameAngle:Int(frame:Int)
        Return Self.frameUtil_AngleIncrementInfo_t.getFrameAngle(frame, Self.angleIncrement_AngleIncrementInfo)
    End Method
    

    Method getAngleIncrement:Int()
        Return Self.angleIncrement_AngleIncrementInfo
    End Method
    

    Method toString:String()
        Return New StringMaker.jinit_StringMaker().append(AngleIncrementInfo_S.jc().INCREMENT).appendshort(Self.angleIncrement_AngleIncrementInfo).toString()
    End Method
    

    Method getClosestGeneralDirection:Int(angle:Int)
        Local closestDirection:JInteger = JR.boxInteger(SmallIntegerSingletonFactory_S.getInstance().getAt(360))
        If (Self.UP_FRAME.intValue() - angle) < (closestDirection.intValue() - angle) Then
            closestDirection = Self.UP_FRAME
        End If
        If (Self.DOWN_FRAME.intValue() - angle) < (closestDirection.intValue() - angle) Then
            closestDirection = Self.DOWN_FRAME
        End If
        If (Self.LEFT_FRAME.intValue() - angle) < (closestDirection.intValue() - angle) Then
            closestDirection = Self.LEFT_FRAME
        End If
        If (Self.RIGHT_FRAME.intValue() - angle) < (closestDirection.intValue() - angle) Then
            closestDirection = Self.RIGHT_FRAME
        End If
        Return closestDirection.intValue()
    End Method
End Type

Type AngleIncrementInfo_S
    Global jinst:AngleIncrementInfo_S
    Field INCREMENT:String

    Function jc:AngleIncrementInfo_S()
        If jinst = Null Then
            jinst = New AngleIncrementInfo_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.INCREMENT = "Inc: "
    End Method
End Type

