' Generated Code Do Not Modify
' package org.allbinary.math
' juses

Type Angle Extends JObject
    Field value_Angle:Int
    

    Method jinit_Angle:Angle(angle_l:Int)
        Self.value_Angle = angle_l
        Return Self
    End Method
    

    Method getValue:Int()
        Return Self.value_Angle
    End Method
End Type

Type Angle_S
    Global jinst:Angle_S

    Function jc:Angle_S()
        If jinst = Null Then
            jinst = New Angle_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

