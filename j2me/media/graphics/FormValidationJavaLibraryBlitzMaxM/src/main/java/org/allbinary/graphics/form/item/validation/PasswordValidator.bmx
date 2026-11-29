' Generated Code Do Not Modify
' package org.allbinary.graphics.form.item.validation
' juses TextFieldItemValidator ABTextFieldItem

Type PasswordValidator Extends TextFieldItemValidator
    

    Method jinit_PasswordValidator:PasswordValidator(textFieldItem:ABTextFieldItem, min:Int, max:Int, allowOnEmpty:Int)
        Self.jinit_TextFieldItemValidator(textFieldItem, min, max, allowOnEmpty)
        Return Self
    End Method
End Type

Type PasswordValidator_S
    Global jinst:PasswordValidator_S

    Function jc:PasswordValidator_S()
        If jinst = Null Then
            jinst = New PasswordValidator_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

