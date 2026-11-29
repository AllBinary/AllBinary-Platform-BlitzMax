' Generated Code Do Not Modify
' package org.osgi.framework
' juses Comparable

Interface ServiceReference Extends Comparable
    Method getProperty:Object(key:String)
    Method getPropertyKeys:String[]()
End Interface

Type ServiceReference_S
    Global jinst:ServiceReference_S

    Function jc:ServiceReference_S()
        If jinst = Null Then
            jinst = New ServiceReference_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

