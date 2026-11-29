' Generated Code Do Not Modify
' package org.osgi.framework
' juses ServiceReference

Interface ServiceRegistration
    Method getReference:ServiceReference()
End Interface

Type ServiceRegistration_S
    Global jinst:ServiceRegistration_S

    Function jc:ServiceRegistration_S()
        If jinst = Null Then
            jinst = New ServiceRegistration_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

