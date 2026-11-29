' Generated Code Do Not Modify
' package org.allbinary.logic.visual.dhtml.html.head.meta
' juses

Type HtmlMetaData Extends JObject
    Field NAME:String
    Field LABEL:String
    Field VALUE:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_HtmlMetaData()
        Self.NAME = "HTMLMETA_NAME"
        Self.LABEL = "HTMLMETA_LABEL"
        Self.VALUE = "meta"
    End Method
    

    Method jinit_HtmlMetaData:HtmlMetaData()
        Self.jfields_HtmlMetaData()
        Return Self
    End Method
End Type

Type HtmlMetaData_S
    Global jinst:HtmlMetaData_S
    Field instance:HtmlMetaData

    Function jc:HtmlMetaData_S()
        If jinst = Null Then
            jinst = New HtmlMetaData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New HtmlMetaData.jinit_HtmlMetaData()
    End Method
    

    Function getInstance:HtmlMetaData()
        Return HtmlMetaData_S.jc().instance
    End Function
End Type

