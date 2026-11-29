' Generated Code Do Not Modify
' package org.allbinary.logic.visual.dhtml.html.input
' juses HtmlValueInput HtmlInputData BooleanFactory

Type HtmlRadioInput Extends HtmlValueInput
    Field CHECKED_HtmlRadioInput:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_HtmlRadioInput()
        Self.CHECKED_HtmlRadioInput = "checked"
    End Method
    

    Method jinit_HtmlRadioInput:HtmlRadioInput(before:String, name:String, value:String, after:String)
        Self.jinit_HtmlValueInput(before, HtmlInputData_S.getInstance().RADIO, name, value, after)
        Self.jfields_HtmlRadioInput()
        Return Self
    End Method
    

    Method setSelected()
        Super.addAttribute(Self.CHECKED_HtmlRadioInput, BooleanFactory_S.getInstance().TRUE_STRING)
    End Method
End Type

Type HtmlRadioInput_S
    Global jinst:HtmlRadioInput_S

    Function jc:HtmlRadioInput_S()
        If jinst = Null Then
            jinst = New HtmlRadioInput_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

