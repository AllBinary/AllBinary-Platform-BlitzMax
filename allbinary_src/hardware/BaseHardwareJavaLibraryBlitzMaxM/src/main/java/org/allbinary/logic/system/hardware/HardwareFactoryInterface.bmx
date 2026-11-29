' Generated Code Do Not Modify
' package org.allbinary.logic.system.hardware
' juses

Interface HardwareFactoryInterface
End Interface

Type HardwareFactoryInterface_S
    Global jinst:HardwareFactoryInterface_S

    Function jc:HardwareFactoryInterface_S()
        If jinst = Null Then
            jinst = New HardwareFactoryInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

