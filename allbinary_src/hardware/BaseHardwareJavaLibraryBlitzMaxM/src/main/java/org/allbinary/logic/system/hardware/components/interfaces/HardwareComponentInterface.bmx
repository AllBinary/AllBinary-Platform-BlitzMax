' Generated Code Do Not Modify
' package org.allbinary.logic.system.hardware.components.interfaces
' juses

Interface HardwareComponentInterface
    Method compareTo:Int(componentInterface:HardwareComponentInterface)
End Interface

Type HardwareComponentInterface_S
    Global jinst:HardwareComponentInterface_S

    Function jc:HardwareComponentInterface_S()
        If jinst = Null Then
            jinst = New HardwareComponentInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

