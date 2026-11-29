' Generated Code Do Not Modify
' package org.allbinary.logic.visual.dhtml.html.head.meta
' juses

Type HtmlMetaAttributesData Extends JObject
    Field NAME_VALUE:String
    Field HTTP_EQUIV_VALUE:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_HtmlMetaAttributesData()
        Self.NAME_VALUE = "name"
        Self.HTTP_EQUIV_VALUE = "http-equiv"
    End Method
    

    Method jinit_HtmlMetaAttributesData:HtmlMetaAttributesData()
        Self.jfields_HtmlMetaAttributesData()
        Return Self
    End Method
End Type

Type HtmlMetaAttributesData_S
    Global jinst:HtmlMetaAttributesData_S
    Field instance:HtmlMetaAttributesData

    Function jc:HtmlMetaAttributesData_S()
        If jinst = Null Then
            jinst = New HtmlMetaAttributesData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New HtmlMetaAttributesData.jinit_HtmlMetaAttributesData()
    End Method
    

    Function getInstance:HtmlMetaAttributesData()
        Return HtmlMetaAttributesData_S.jc().instance
    End Function
End Type

