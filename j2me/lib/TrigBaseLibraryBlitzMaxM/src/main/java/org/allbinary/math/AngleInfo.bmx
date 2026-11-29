' Generated Code Do Not Modify
' package org.allbinary.math
' juses AngleIncrementInfo AngleIncrementInfoFactory FrameUtil StringMaker CommonSeps StringUtil

Type AngleInfo Extends JObject
    Field angleIncrementInfo_AngleInfo_t:AngleIncrementInfo
    Field angle_AngleInfo:Int
    Field frameUtil_AngleInfo_t:FrameUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AngleInfo()
        Self.angle_AngleInfo = 0
        Self.frameUtil_AngleInfo_t = FrameUtil_S.getInstance()
    End Method
    

    Method jinit_AngleInfo:AngleInfo(angleIncrementInfo_l:AngleIncrementInfo)
        Self.jfields_AngleInfo()
        Self.angleIncrementInfo_AngleInfo_t = angleIncrementInfo_l
        Return Self
    End Method
    

    Method adjustAngle(frame:Int)
        Local newAngle:Int = (Self.angleIncrementInfo_AngleInfo_t.getAngleIncrement() * frame) - 90
        Self.setAngle(JR.toShort(Int(Self.frameUtil_AngleInfo_t.adjustAngleToFrameAngle(newAngle))))
    End Method
    

    Method getAngle:Int()
        Return Self.angle_AngleInfo
    End Method
    

    Method setAngle(angle:Int)
        Self.angle_AngleInfo = angle
    End Method
    

    Method getAngleIncrementInfo:AngleIncrementInfo()
        Return Self.angleIncrementInfo_AngleInfo_t
    End Method
    

    Method toString:String()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(AngleInfo_S.jc().ANGLE)
        stringBuffer.appendshort(Self.angle_AngleInfo)
        stringBuffer.append(CommonSeps_S.getInstance().SPACE)
        stringBuffer.append(StringUtil_S.getInstance().toString(Self.getAngleIncrementInfo()))
        Return stringBuffer.toString()
    End Method
End Type

Type AngleInfo_S
    Global jinst:AngleInfo_S
    Field ANGLE:String

    Function jc:AngleInfo_S()
        If jinst = Null Then
            jinst = New AngleInfo_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.ANGLE = "Angle: "
    End Method
    

    Function getInstance:AngleInfo(angleIncrement:Int)
        Return New AngleInfo.jinit_AngleInfo(AngleIncrementInfoFactory_S.getInstance().getAt(angleIncrement))
    End Function
End Type

