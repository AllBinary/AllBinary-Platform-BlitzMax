' Generated Code Do Not Modify
' package org.allbinary.logic.io
' juses DataOutputStream OutputStream

Type AbDataOutputStream Extends DataOutputStream
    

    Method jinit_AbDataOutputStream:AbDataOutputStream(out:OutputStream)
        Self.jinit_DataOutputStream(out)
        Return Self
    End Method
End Type

Type AbDataOutputStream_S
    Global jinst:AbDataOutputStream_S

    Function jc:AbDataOutputStream_S()
        If jinst = Null Then
            jinst = New AbDataOutputStream_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

