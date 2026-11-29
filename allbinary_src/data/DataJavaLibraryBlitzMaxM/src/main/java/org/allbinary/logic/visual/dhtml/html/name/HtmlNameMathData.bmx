' Generated Code Do Not Modify
' package org.allbinary.logic.visual.dhtml.html.name
' juses

Type HtmlNameMathData Extends JObject
    Field EQUALS:String
    Field PLUS:String
    Field MINUS:String
    Field DIVIDE:String
    Field MULTIPLY:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_HtmlNameMathData()
        Self.EQUALS = "_EQUALS_"
        Self.PLUS = "_PLUS_"
        Self.MINUS = "_MINUS_"
        Self.DIVIDE = "_DIVIDE_"
        Self.MULTIPLY = "_MULTIPLY_"
    End Method
    

    Method jinit_HtmlNameMathData:HtmlNameMathData()
        Self.jfields_HtmlNameMathData()
        Return Self
    End Method
End Type

Type HtmlNameMathData_S
    Global jinst:HtmlNameMathData_S
    Field instance:HtmlNameMathData

    Function jc:HtmlNameMathData_S()
        If jinst = Null Then
            jinst = New HtmlNameMathData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New HtmlNameMathData.jinit_HtmlNameMathData()
    End Method
    

    Function getInstance:HtmlNameMathData()
        Return HtmlNameMathData_S.jc().instance
    End Function
End Type

