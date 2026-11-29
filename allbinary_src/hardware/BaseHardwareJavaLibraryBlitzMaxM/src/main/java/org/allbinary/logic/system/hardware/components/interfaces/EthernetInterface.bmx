' Generated Code Do Not Modify
' package org.allbinary.logic.system.hardware.components.interfaces
' juses

Interface EthernetInterface
End Interface

Type EthernetInterface_S
    Global jinst:EthernetInterface_S

    Function jc:EthernetInterface_S()
        If jinst = Null Then
            jinst = New EthernetInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

