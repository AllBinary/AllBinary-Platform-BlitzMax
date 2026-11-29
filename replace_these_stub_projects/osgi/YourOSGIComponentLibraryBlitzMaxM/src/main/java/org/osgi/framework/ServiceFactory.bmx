' Generated Code Do Not Modify
' package org.osgi.framework
' juses

Interface ServiceFactory
End Interface

Type ServiceFactory_S
    Global jinst:ServiceFactory_S

    Function jc:ServiceFactory_S()
        If jinst = Null Then
            jinst = New ServiceFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

