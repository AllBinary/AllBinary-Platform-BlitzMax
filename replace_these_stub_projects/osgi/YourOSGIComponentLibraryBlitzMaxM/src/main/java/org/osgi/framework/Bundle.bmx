' Generated Code Do Not Modify
' package org.osgi.framework
' juses BundleException

Interface Bundle
    Method getSymbolicName:String()
    Method start()
    Method start(options:Int)
End Interface

Type Bundle_S
    Global jinst:Bundle_S

    Function jc:Bundle_S()
        If jinst = Null Then
            jinst = New Bundle_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

