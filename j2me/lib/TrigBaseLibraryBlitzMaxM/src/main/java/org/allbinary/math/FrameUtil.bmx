' Generated Code Do Not Modify
' package org.allbinary.math
' juses AngleFactory

Type FrameUtil Extends JObject
    

    Method jinit_FrameUtil:FrameUtil()
        Return Self
    End Method
    

    Method getFrameForAngle:Int(angle:Int, angleIncrement:Int)
        Return (Self.adjustAngleToFrameAngle(angle) / JR.nzI(angleIncrement))
    End Method
    

    Method getFrameAngle:Int(frame:Int, angleIncrement:Int)
        Local frameAngle:Int = (angleIncrement * frame) - 90
        Return Self.adjustAngleToFrameAngle(frameAngle)
    End Method
    

    Method adjustAngleToFrameAngle:Int(currentAngle:Int)
        Local angleFactory_l:AngleFactory = AngleFactory_S.getInstance()
        If currentAngle > 359 Then
            currentAngle = (currentAngle - angleFactory_l.TOTAL_ANGLE)
            #jl1
            While currentAngle > 359
                currentAngle = (currentAngle - angleFactory_l.TOTAL_ANGLE)
            Wend
        End If
        If currentAngle < 0 Then
            currentAngle = (currentAngle + angleFactory_l.TOTAL_ANGLE)
            #jl2
            While currentAngle < 0
                currentAngle = (currentAngle + angleFactory_l.TOTAL_ANGLE)
            Wend
        End If
        Return currentAngle
    End Method
End Type

Type FrameUtil_S
    Global jinst:FrameUtil_S
    Field instance:FrameUtil

    Function jc:FrameUtil_S()
        If jinst = Null Then
            jinst = New FrameUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New FrameUtil.jinit_FrameUtil()
    End Method
    

    Function getInstance:FrameUtil()
        Return FrameUtil_S.jc().instance
    End Function
End Type

