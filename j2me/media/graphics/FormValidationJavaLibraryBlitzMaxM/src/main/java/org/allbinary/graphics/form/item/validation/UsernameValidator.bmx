' Generated Code Do Not Modify
' package org.allbinary.graphics.form.item.validation
' juses TextFieldItemValidator ABTextFieldItem

Type UsernameValidator Extends TextFieldItemValidator
    

    Method jinit_UsernameValidator:UsernameValidator(textFieldItem:ABTextFieldItem, min:Int, max:Int, allowOnEmpty:Int)
        Self.jinit_TextFieldItemValidator(textFieldItem, min, max, allowOnEmpty)
        Return Self
    End Method
End Type

Type UsernameValidator_S
    Global jinst:UsernameValidator_S

    Function jc:UsernameValidator_S()
        If jinst = Null Then
            jinst = New UsernameValidator_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

