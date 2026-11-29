' Generated Code Do Not Modify
' package org.allbinary.math
' juses LogUtil Angle NamedAngle CommonStrings CommonPhoneStrings FrameUtil RuntimeException StringMaker CommonSeps

Type AngleFactory Extends JObject
    Field logUtil_t:LogUtil
    Field TOTAL_ANGLE:Int
    Field QUARTER_TOTAL_ANGLE:Int
    Field angleArray_AngleFactory:Angle[]
    Field NEGATIVE_ONE_AngleFactory:Int
    Field NOT_ANGLE:NamedAngle
    Field DOWN:NamedAngle
    Field UP:NamedAngle
    Field LEFT:NamedAngle
    Field RIGHT:NamedAngle
    Field frameUtil_AngleFactory_t:FrameUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AngleFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.TOTAL_ANGLE = 360
        Self.QUARTER_TOTAL_ANGLE = 90
        Self.angleArray_AngleFactory = New Angle[Self.TOTAL_ANGLE]
        Self.NEGATIVE_ONE_AngleFactory = JR.toShort(Int(-1))
        Self.NOT_ANGLE = New NamedAngle.jinit_NamedAngle(Self.NEGATIVE_ONE_AngleFactory, CommonStrings_S.getInstance().EMPTY)
        Self.frameUtil_AngleFactory_t = FrameUtil_S.getInstance()
    End Method
    

    Method jinit_AngleFactory:AngleFactory()
        Self.jfields_AngleFactory()
        Local commonPhoneStrings_l:CommonPhoneStrings = CommonPhoneStrings_S.getInstance()
        Local total:Int = JR.toShort(Int(Self.angleArray_AngleFactory.Length))
        Self.UP = New NamedAngle.jinit_NamedAngle(JR.toShort(Int(0)), commonPhoneStrings_l.UP)
        Self.angleArray_AngleFactory[0] = Self.UP
        If 1 Then
            Local index:Int = 1
            #jl1
            While index < 90
            Self.angleArray_AngleFactory[index] = New Angle.jinit_Angle(JR.toShort(Int(index)))
                index :+ 1
            Wend
        End If
        Self.RIGHT = New NamedAngle.jinit_NamedAngle(JR.toShort(Int(90)), commonPhoneStrings_l.RIGHT)
        Self.angleArray_AngleFactory[90] = Self.RIGHT
        If 1 Then
            Local index:Int = 91
            #jl2
            While index < 180
            Self.angleArray_AngleFactory[index] = New Angle.jinit_Angle(JR.toShort(Int(index)))
                index :+ 1
            Wend
        End If
        Self.DOWN = New NamedAngle.jinit_NamedAngle(JR.toShort(Int(180)), commonPhoneStrings_l.DOWN)
        Self.angleArray_AngleFactory[180] = Self.DOWN
        If 1 Then
            Local index:Int = 181
            #jl3
            While index < 270
            Self.angleArray_AngleFactory[index] = New Angle.jinit_Angle(JR.toShort(Int(index)))
                index :+ 1
            Wend
        End If
        Self.LEFT = New NamedAngle.jinit_NamedAngle(JR.toShort(Int(270)), commonPhoneStrings_l.LEFT)
        Self.angleArray_AngleFactory[270] = Self.LEFT
        If 1 Then
            Local index:Int = 271
            #jl4
            While index < total
            Self.angleArray_AngleFactory[index] = New Angle.jinit_Angle(JR.toShort(Int(index)))
                index :+ 1
            Wend
        End If
        Return Self
    End Method
    

    Method getAt:Angle(index:Int)
        Local adjustedIndex:Int = Self.frameUtil_AngleFactory_t.adjustAngleToFrameAngle(index)
        Return Self.angleArray_AngleFactory[adjustedIndex]
    End Method
    

    Method getClosestDirection:Angle(angle_l:Int)
        If ((angle_l >= 315) And (angle_l < 360)) Or ((angle_l >= 0) And (angle_l < 45)) Then
            Return Self.UP
        ElseIf (angle_l >= 45) And (angle_l < 135) Then
            Return Self.RIGHT
        ElseIf (angle_l >= 135) And (angle_l < 225) Then
            Return Self.DOWN
        ElseIf (angle_l >= 225) And (angle_l < 315) Then
            Return Self.LEFT
        End If
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getGeneralDirection:Angle()
        Return Self.NOT_ANGLE
    End Method
End Type

Type AngleFactory_S
    Global jinst:AngleFactory_S
    Field instance:AngleFactory

    Function jc:AngleFactory_S()
        If jinst = Null Then
            jinst = New AngleFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New AngleFactory.jinit_AngleFactory()
    End Method
    

    Function getInstance:AngleFactory()
        Return AngleFactory_S.jc().instance
    End Function
    

    Function main(args:String[])
        Local stringMaker_l:StringMaker = New StringMaker.jinit_StringMaker()
        Local angleFactory_l:AngleFactory = AngleFactory_S.getInstance()
        If 1 Then
            Local index:Int = 0
            #jl5
            While index < 360
            stringMaker_l.appendint(index).append(CommonSeps_S.getInstance().FORWARD_SLASH).appendshort(angleFactory_l.getClosestDirection(index).getValue()).append(CommonSeps_S.getInstance().NEW_LINE)
                index :+ 1
            Wend
        End If
        LogUtil_S.getInstance().putF(stringMaker_l.toString(), "main", "main")
    End Function
End Type

