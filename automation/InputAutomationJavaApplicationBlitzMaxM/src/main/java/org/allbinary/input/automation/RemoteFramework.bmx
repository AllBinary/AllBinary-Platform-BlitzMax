' Generated Code Do Not Modify
' package org.allbinary.input.automation
' juses BundleContext Map

Interface RemoteFramework
    Method connect:BundleContext(host:String)
    Method disconnect(bc:BundleContext)
    Method getSystemProperties:Map(bc:BundleContext)
End Interface

Type RemoteFramework_S
    Global jinst:RemoteFramework_S

    Function jc:RemoteFramework_S()
        If jinst = Null Then
            jinst = New RemoteFramework_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

