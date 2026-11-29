' Generated Code Do Not Modify
' package org.allbinary.animation.text
' juses CustomTextBox CommandListener Font BasicColor Exception

Type CustomTextBox2 Extends CustomTextBox
    

    Method jinit_CustomTextBox2:CustomTextBox2(cmdListener:CommandListener, label:String, text:String, maxSize:Int, constraints:Int, font_l:Font, backgroundBasicColor:BasicColor, foregroundBasicColor:BasicColor)
        Self.jinit_CustomTextBox(cmdListener, label, text, maxSize, constraints, font_l, backgroundBasicColor, foregroundBasicColor)
        Self.getTextFieldItem().setFocus(True)
        Return Self
    End Method
End Type

Type CustomTextBox2_S
    Global jinst:CustomTextBox2_S

    Function jc:CustomTextBox2_S()
        If jinst = Null Then
            jinst = New CustomTextBox2_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

