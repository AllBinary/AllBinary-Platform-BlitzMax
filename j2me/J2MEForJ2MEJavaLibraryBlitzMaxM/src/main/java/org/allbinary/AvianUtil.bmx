' Generated Code Do Not Modify
' package org.allbinary
' juses

Type AvianUtil Extends JObject

    Method jinit_AvianUtil:AvianUtil()
        Return Self
    End Method
End Type

Type AvianUtil_S
    Global jinst:AvianUtil_S

    Function jc:AvianUtil_S()
        If jinst = Null Then
            jinst = New AvianUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function isAvian:Int()
        Return False
    End Function
End Type

