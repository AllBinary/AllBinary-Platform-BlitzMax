' Generated Code Do Not Modify
' package org.allbinary.graph
' juses

Type V Extends JObject

    Method jinit_V:V()
        Return Self
    End Method
    

    Method getId:Int()
        Return 0
    End Method
End Type

Type V_S
    Global jinst:V_S

    Function jc:V_S()
        If jinst = Null Then
            jinst = New V_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

