' Generated Code Do Not Modify
' package org.allbinary.logic.system.os
' juses GenericOperatingSystem

Type NoOperatingSystem Extends GenericOperatingSystem
    

    Method jinit_NoOperatingSystem:NoOperatingSystem()
        Self.jinit_GenericOperatingSystem()
        Return Self
    End Method
End Type

Type NoOperatingSystem_S
    Global jinst:NoOperatingSystem_S
    Field NO_OPERATING_SYSTEM:GenericOperatingSystem

    Function jc:NoOperatingSystem_S()
        If jinst = Null Then
            jinst = New NoOperatingSystem_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NO_OPERATING_SYSTEM = New GenericOperatingSystem.jinit_GenericOperatingSystem()
    End Method
End Type

