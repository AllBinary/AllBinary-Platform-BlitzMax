' Generated Code Do Not Modify
' package org.allbinary.logic.system.hardware.components.interfaces
' juses

Interface VideoInterface
End Interface

Type VideoInterface_S
    Global jinst:VideoInterface_S

    Function jc:VideoInterface_S()
        If jinst = Null Then
            jinst = New VideoInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

