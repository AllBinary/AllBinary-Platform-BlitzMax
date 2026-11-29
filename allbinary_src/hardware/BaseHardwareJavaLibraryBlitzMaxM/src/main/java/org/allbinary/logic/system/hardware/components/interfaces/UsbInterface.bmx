' Generated Code Do Not Modify
' package org.allbinary.logic.system.hardware.components.interfaces
' juses

Interface UsbInterface
End Interface

Type UsbInterface_S
    Global jinst:UsbInterface_S

    Function jc:UsbInterface_S()
        If jinst = Null Then
            jinst = New UsbInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

