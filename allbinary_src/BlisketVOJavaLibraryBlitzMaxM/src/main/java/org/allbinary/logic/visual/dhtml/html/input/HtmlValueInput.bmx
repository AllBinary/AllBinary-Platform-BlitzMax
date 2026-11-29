' Generated Code Do Not Modify
' package org.allbinary.logic.visual.dhtml.html.input
' juses HtmlInput StringUtil

Type HtmlValueInput Extends HtmlInput
    Field value_HtmlValueInput_u0:String
    Field VALUE_HtmlValueInput_u5:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_HtmlValueInput()
        Self.VALUE_HtmlValueInput_u5 = "VALUE"
    End Method
    

    Method jinit_HtmlValueInput:HtmlValueInput(before:String, type_:String, name:String, value:String, after:String)
        Self.jinit_HtmlInput(before, type_, name, after)
        Self.jfields_HtmlValueInput()
        Local stringUtil_l:StringUtil = StringUtil_S.getInstance()
        Self.value_HtmlValueInput_u0 = stringUtil_l.EMPTY_STRING
        Self.addAttribute(Self.VALUE_HtmlValueInput_u5, value)
        Return Self
    End Method
End Type

Type HtmlValueInput_S
    Global jinst:HtmlValueInput_S

    Function jc:HtmlValueInput_S()
        If jinst = Null Then
            jinst = New HtmlValueInput_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

