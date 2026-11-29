' Generated Code Do Not Modify
' package org.allbinary.logic.visual.dhtml.html.input
' juses HtmlValueInput JInteger

Type HtmlLengthInput Extends HtmlValueInput
    Field MAXLENGTH_HtmlLengthInput:String
    Field SIZE_HtmlLengthInput_u4:String
    Field length_HtmlLengthInput:String
    Field size_HtmlLengthInput_u0:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_HtmlLengthInput()
        Self.MAXLENGTH_HtmlLengthInput = "MAXLENGTH"
        Self.SIZE_HtmlLengthInput_u4 = "SIZE"
    End Method
    

    Method jinit_HtmlLengthInput:HtmlLengthInput(before:String, type_:String, name:String, value:String, after:String)
        Self.jinit_HtmlValueInput(before, type_, name, value, after)
        Self.jfields_HtmlLengthInput()
        Return Self
    End Method
    

    Method setMaxLength(length:JInteger)
        Self.Length = JR.newString(length.toString())
        Self.addAttribute(Self.MAXLENGTH_HtmlLengthInput, Self.Length)
    End Method
    

    Method setSize(size:JInteger)
        Self.size_HtmlLengthInput_u0 = JR.newString(size.toString())
        Self.addAttribute(Self.MAXLENGTH_HtmlLengthInput, Self.size_HtmlLengthInput_u0)
    End Method
End Type

Type HtmlLengthInput_S
    Global jinst:HtmlLengthInput_S

    Function jc:HtmlLengthInput_S()
        If jinst = Null Then
            jinst = New HtmlLengthInput_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

