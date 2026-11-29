' Generated Code Do Not Modify
' package org.allbinary.init
' juses Exception

Interface InitInterface
    Method init()
End Interface

Type InitInterface_S
    Global jinst:InitInterface_S

    Function jc:InitInterface_S()
        If jinst = Null Then
            jinst = New InitInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

