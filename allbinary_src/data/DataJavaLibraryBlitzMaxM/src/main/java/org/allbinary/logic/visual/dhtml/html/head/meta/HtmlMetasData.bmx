' Generated Code Do Not Modify
' package org.allbinary.logic.visual.dhtml.html.head.meta
' juses

Type HtmlMetasData Extends JObject
    Field NAME:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_HtmlMetasData()
        Self.NAME = "HTMLMETAS_NAME"
    End Method
    

    Method jinit_HtmlMetasData:HtmlMetasData()
        Self.jfields_HtmlMetasData()
        Return Self
    End Method
End Type

Type HtmlMetasData_S
    Global jinst:HtmlMetasData_S
    Field instance:HtmlMetasData

    Function jc:HtmlMetasData_S()
        If jinst = Null Then
            jinst = New HtmlMetasData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New HtmlMetasData.jinit_HtmlMetasData()
    End Method
    

    Function getInstance:HtmlMetasData()
        Return HtmlMetasData_S.jc().instance
    End Function
End Type

