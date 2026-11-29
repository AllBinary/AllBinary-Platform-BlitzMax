' Generated Code Do Not Modify
' package org.allbinary.logic.system.hardware.components.interfaces
' juses

Interface HardDriveControllerInterface
End Interface

Type HardDriveControllerInterface_S
    Global jinst:HardDriveControllerInterface_S

    Function jc:HardDriveControllerInterface_S()
        If jinst = Null Then
            jinst = New HardDriveControllerInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

