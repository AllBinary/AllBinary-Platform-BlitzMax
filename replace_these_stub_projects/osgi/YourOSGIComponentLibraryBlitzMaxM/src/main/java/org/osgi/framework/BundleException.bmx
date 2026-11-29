' Generated Code Do Not Modify
' package org.osgi.framework
' juses Exception

Type BundleException Extends Exception

    Method jinit_BundleException:BundleException()
        Self.jinit_Exception()
        Return Self
    End Method
End Type

Type BundleException_S
    Global jinst:BundleException_S

    Function jc:BundleException_S()
        If jinst = Null Then
            jinst = New BundleException_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

