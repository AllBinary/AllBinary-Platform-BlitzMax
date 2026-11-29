' Generated Code Do Not Modify
' package org.osgi.framework
' juses StringUtil

Interface Constants
End Interface

Type Constants_S
    Global jinst:Constants_S
    Field BUNDLE_SYMBOLICNAME:String

    Function jc:Constants_S()
        If jinst = Null Then
            jinst = New Constants_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.BUNDLE_SYMBOLICNAME = StringUtil_S.getInstance().EMPTY_STRING
    End Method
End Type

