' Generated Code Do Not Modify
' package org.osgi.framework
' juses

Interface BundleActivator
End Interface

Type BundleActivator_S
    Global jinst:BundleActivator_S

    Function jc:BundleActivator_S()
        If jinst = Null Then
            jinst = New BundleActivator_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

