' Generated Code Do Not Modify
' package org.allbinary.logic.system.hardware.components.interfaces
' juses

Interface MediaInterface
End Interface

Type MediaInterface_S
    Global jinst:MediaInterface_S

    Function jc:MediaInterface_S()
        If jinst = Null Then
            jinst = New MediaInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

