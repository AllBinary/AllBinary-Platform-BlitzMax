' Generated Code Do Not Modify
' package org.allbinary.logic.math
' juses BasicDecimal StringMaker

Type Orientation Extends JObject
    Field yaw:BasicDecimal
    Field pitch:BasicDecimal
    Field roll:BasicDecimal

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_Orientation()
        Self.yaw = New BasicDecimal.jinit_BasicDecimal(0)
        Self.pitch = New BasicDecimal.jinit_BasicDecimal(0)
        Self.roll = New BasicDecimal.jinit_BasicDecimal(0)
    End Method
    

    Method jinit_Orientation:Orientation(yaw:Int, pitch:Int, roll:Int)
        Self.jfields_Orientation()
        Self.yaw.setint(yaw)
        Self.pitch.setint(pitch)
        Self.roll.setint(roll)
        Return Self
    End Method
    

    Method toString:String()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append("Y: ")
        stringBuffer.append(Self.yaw.toString())
        stringBuffer.append(" P: ")
        stringBuffer.append(Self.pitch.toString())
        stringBuffer.append(" R: ")
        stringBuffer.append(Self.roll.toString())
        Return stringBuffer.toString()
    End Method
End Type

Type Orientation_S
    Global jinst:Orientation_S
    Field NONE:Orientation
    Field SINGLETON:Orientation

    Function jc:Orientation_S()
        If jinst = Null Then
            jinst = New Orientation_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NONE = New Orientation.jinit_Orientation(0, 0, 0)
        Self.SINGLETON = New Orientation.jinit_Orientation(0, 0, 0)
    End Method
    

    Function getInstance:Orientation(yaw:Int, pitch:Int, roll:Int)
        Orientation_S.jc().SINGLETON.yaw.setint(yaw)
        Orientation_S.jc().SINGLETON.pitch.setint(pitch)
        Orientation_S.jc().SINGLETON.roll.setint(roll)
        Return Orientation_S.jc().SINGLETON
    End Function
End Type

