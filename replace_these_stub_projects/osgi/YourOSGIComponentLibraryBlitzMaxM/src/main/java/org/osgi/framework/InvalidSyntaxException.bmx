' Generated Code Do Not Modify
' package org.osgi.framework
' juses Exception

Type InvalidSyntaxException Extends Exception

    Method jinit_InvalidSyntaxException:InvalidSyntaxException()
        Self.jinit_Exception()
        Return Self
    End Method
End Type

Type InvalidSyntaxException_S
    Global jinst:InvalidSyntaxException_S

    Function jc:InvalidSyntaxException_S()
        If jinst = Null Then
            jinst = New InvalidSyntaxException_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

