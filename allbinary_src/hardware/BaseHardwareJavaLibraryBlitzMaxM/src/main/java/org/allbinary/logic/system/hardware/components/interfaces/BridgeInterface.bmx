' Generated Code Do Not Modify
' package org.allbinary.logic.system.hardware.components.interfaces
' juses

Interface BridgeInterface
End Interface

Type BridgeInterface_S
    Global jinst:BridgeInterface_S

    Function jc:BridgeInterface_S()
        If jinst = Null Then
            jinst = New BridgeInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

