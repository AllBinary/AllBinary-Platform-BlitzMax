' Generated Code Do Not Modify
' package org.allbinary.logic.visual.dhtml.html.input
' juses HtmlLengthInput HtmlInputData JInteger

Type HtmlTextInput Extends HtmlLengthInput
    

    Method jinit_HtmlTextInput:HtmlTextInput(before:String, name:String, value:String, after:String)
        Self.jinit_HtmlLengthInput(before, HtmlInputData_S.getInstance().TEXT, name, value, after)
        Self.setSize(New JInteger.jinit_JInteger(19))
        Self.setMaxLength(New JInteger.jinit_JInteger(60))
        Return Self
    End Method
End Type

Type HtmlTextInput_S
    Global jinst:HtmlTextInput_S

    Function jc:HtmlTextInput_S()
        If jinst = Null Then
            jinst = New HtmlTextInput_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

