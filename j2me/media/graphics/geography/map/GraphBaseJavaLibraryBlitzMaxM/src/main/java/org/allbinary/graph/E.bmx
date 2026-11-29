' Generated Code Do Not Modify
' package org.allbinary.graph
' juses

Type E Extends JObject

    Method jinit_E:E()
        Return Self
    End Method
    

    Method newInstance:E()
        Return E_S.jc().e_t
    End Method
End Type

Type E_S
    Global jinst:E_S
    Field e_t:E

    Function jc:E_S()
        If jinst = Null Then
            jinst = New E_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.e_t = New E.jinit_E()
    End Method
End Type

