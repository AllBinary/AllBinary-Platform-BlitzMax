' Generated Code Do Not Modify
' package org.allbinary.math
' juses Angle

Type NamedAngle Extends Angle
    Field name:String
    

    Method jinit_NamedAngle:NamedAngle(angle_l:Int, name:String)
        Self.jinit_Angle(angle_l)
        Self.name = name
        Return Self
    End Method
End Type

Type NamedAngle_S
    Global jinst:NamedAngle_S

    Function jc:NamedAngle_S()
        If jinst = Null Then
            jinst = New NamedAngle_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

