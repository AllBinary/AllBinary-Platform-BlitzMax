' Generated Code Do Not Modify
' package org.allbinary.logic.system.os.linux
' juses GenericOperatingSystem Exception

Type LinuxOS Extends GenericOperatingSystem
    

    Method jinit_LinuxOS:LinuxOS()
        Self.jinit_GenericOperatingSystem()
        Self.scalable = True
        Return Self
    End Method
    

    Method isAutoHide:Int()
        Return True
    End Method
End Type

Type LinuxOS_S
    Global jinst:LinuxOS_S

    Function jc:LinuxOS_S()
        If jinst = Null Then
            jinst = New LinuxOS_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

