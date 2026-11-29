' Generated Code Do Not Modify
' package org.allbinary.logic.visual.dhtml.html.input
' juses

Type HtmlInputData Extends JObject
    Field TEXT:String
    Field RADIO:String
    Field CHECKBOX:String
    Field HIDDEN:String
    Field IMAGE:String
    Field PASSWORD:String
    Field RESET:String
    Field SUBMIT:String
    Field TYPES:String[]

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_HtmlInputData()
        Self.TEXT = "text"
        Self.RADIO = "radio"
        Self.CHECKBOX = "checkbox"
        Self.HIDDEN = "hidden"
        Self.IMAGE = "image"
        Self.PASSWORD = "password"
        Self.RESET = "reset"
        Self.SUBMIT = "submit"
        Self.TYPES = [String(Self.TEXT), String(Self.RADIO), String(Self.CHECKBOX), String(Self.HIDDEN), String(Self.IMAGE), String(Self.PASSWORD), String(Self.RADIO), String(Self.RESET), String(Self.SUBMIT)]
    End Method

    Method jinit_HtmlInputData:HtmlInputData()
        Self.jfields_HtmlInputData()
        Return Self
    End Method
End Type

Type HtmlInputData_S
    Global jinst:HtmlInputData_S
    Field instance:HtmlInputData

    Function jc:HtmlInputData_S()
        If jinst = Null Then
            jinst = New HtmlInputData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New HtmlInputData.jinit_HtmlInputData()
    End Method
    

    Function getInstance:HtmlInputData()
        Return HtmlInputData_S.jc().instance
    End Function
End Type

