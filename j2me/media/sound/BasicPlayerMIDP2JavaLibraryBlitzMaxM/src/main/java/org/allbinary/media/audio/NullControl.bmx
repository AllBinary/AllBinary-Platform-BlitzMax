' Generated Code Do Not Modify
' package org.allbinary.media.audio
' juses Control

Type NullControl Extends JObject Implements Control

    Method jinit_NullControl:NullControl()
        Return Self
    End Method
End Type

Type NullControl_S
    Global jinst:NullControl_S

    Function jc:NullControl_S()
        If jinst = Null Then
            jinst = New NullControl_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

