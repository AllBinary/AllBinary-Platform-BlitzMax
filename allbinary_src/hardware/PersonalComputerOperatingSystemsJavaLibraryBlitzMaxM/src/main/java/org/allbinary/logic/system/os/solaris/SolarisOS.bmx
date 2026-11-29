' Generated Code Do Not Modify
' package org.allbinary.logic.system.os.solaris
' juses GenericOperatingSystem Exception

Type SolarisOS Extends GenericOperatingSystem
    

    Method jinit_SolarisOS:SolarisOS()
        Self.jinit_GenericOperatingSystem()
        Self.scalable = True
        Return Self
    End Method
    

    Method isAutoHide:Int()
        Return True
    End Method
End Type

Type SolarisOS_S
    Global jinst:SolarisOS_S

    Function jc:SolarisOS_S()
        If jinst = Null Then
            jinst = New SolarisOS_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

