' Generated Code Do Not Modify
' package org.allbinary.logic.visual.dhtml.html.input
' juses HtmlValueInput HtmlInputData

Type HtmlSubmitInput Extends HtmlValueInput
    

    Method jinit_HtmlSubmitInput:HtmlSubmitInput(before:String, name:String, value:String, after:String)
        Self.jinit_HtmlValueInput(before, HtmlInputData_S.getInstance().SUBMIT, name, value, after)
        Return Self
    End Method
End Type

Type HtmlSubmitInput_S
    Global jinst:HtmlSubmitInput_S

    Function jc:HtmlSubmitInput_S()
        If jinst = Null Then
            jinst = New HtmlSubmitInput_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

