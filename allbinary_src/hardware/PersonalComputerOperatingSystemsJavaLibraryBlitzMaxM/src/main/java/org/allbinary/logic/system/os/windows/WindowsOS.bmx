' Generated Code Do Not Modify
' package org.allbinary.logic.system.os.windows
' juses GenericOperatingSystem Exception

Type WindowsOS Extends GenericOperatingSystem
    

    Method jinit_WindowsOS:WindowsOS()
        Self.jinit_GenericOperatingSystem()
        Self.scalable = True
        Return Self
    End Method
    

    Method isAutoHide:Int()
        Return True
    End Method
End Type

Type WindowsOS_S
    Global jinst:WindowsOS_S

    Function jc:WindowsOS_S()
        If jinst = Null Then
            jinst = New WindowsOS_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

