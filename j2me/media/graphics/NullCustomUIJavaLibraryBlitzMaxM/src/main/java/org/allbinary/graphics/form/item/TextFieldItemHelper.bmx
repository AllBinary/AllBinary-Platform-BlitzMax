' Generated Code Do Not Modify
' package org.allbinary.graphics.form.item
' juses

Type TextFieldItemHelper Extends JObject

    Method jinit_TextFieldItemHelper:TextFieldItemHelper()
        Return Self
    End Method
End Type

Type TextFieldItemHelper_S
    Global jinst:TextFieldItemHelper_S

    Function jc:TextFieldItemHelper_S()
        If jinst = Null Then
            jinst = New TextFieldItemHelper_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

