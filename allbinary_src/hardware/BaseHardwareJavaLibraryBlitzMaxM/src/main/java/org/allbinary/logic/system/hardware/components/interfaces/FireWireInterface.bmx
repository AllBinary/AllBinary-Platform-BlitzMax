' Generated Code Do Not Modify
' package org.allbinary.logic.system.hardware.components.interfaces
' juses

Interface FireWireInterface
End Interface

Type FireWireInterface_S
    Global jinst:FireWireInterface_S

    Function jc:FireWireInterface_S()
        If jinst = Null Then
            jinst = New FireWireInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

