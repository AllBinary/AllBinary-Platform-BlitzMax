' Generated Code Do Not Modify
' package org.allbinary.logic.system.hardware.components.interfaces
' juses

Interface MonitorInterface
End Interface

Type MonitorInterface_S
    Global jinst:MonitorInterface_S

    Function jc:MonitorInterface_S()
        If jinst = Null Then
            jinst = New MonitorInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

