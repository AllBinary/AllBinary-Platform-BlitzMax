' Generated Code Do Not Modify
' package org.allbinary.logic.system.hardware.components.interfaces
' juses

Interface HardDriveInterface
End Interface

Type HardDriveInterface_S
    Global jinst:HardDriveInterface_S

    Function jc:HardDriveInterface_S()
        If jinst = Null Then
            jinst = New HardDriveInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

