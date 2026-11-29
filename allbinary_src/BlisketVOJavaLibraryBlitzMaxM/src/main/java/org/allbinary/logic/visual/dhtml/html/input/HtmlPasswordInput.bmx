' Generated Code Do Not Modify
' package org.allbinary.logic.visual.dhtml.html.input
' juses HtmlLengthInput HtmlInputData JInteger

Type HtmlPasswordInput Extends HtmlLengthInput
    

    Method jinit_HtmlPasswordInput:HtmlPasswordInput(before:String, name:String, value:String, after:String)
        Self.jinit_HtmlLengthInput(before, HtmlInputData_S.getInstance().PASSWORD, name, value, after)
        Self.setSize(New JInteger.jinit_JInteger(32))
        Self.setMaxLength(New JInteger.jinit_JInteger(128))
        Return Self
    End Method
End Type

Type HtmlPasswordInput_S
    Global jinst:HtmlPasswordInput_S

    Function jc:HtmlPasswordInput_S()
        If jinst = Null Then
            jinst = New HtmlPasswordInput_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

