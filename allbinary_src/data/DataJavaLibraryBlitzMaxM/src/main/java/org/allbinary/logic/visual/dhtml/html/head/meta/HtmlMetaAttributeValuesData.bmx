' Generated Code Do Not Modify
' package org.allbinary.logic.visual.dhtml.html.head.meta
' juses

Type HtmlMetaAttributeValuesData Extends JObject
    Field ABSTRACT_:String
    Field DESCRIPTION:String
    Field KEYWORDS:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_HtmlMetaAttributeValuesData()
        Self.ABSTRACT_ = "abstract"
        Self.DESCRIPTION = "description"
        Self.KEYWORDS = "keywords"
    End Method
    

    Method jinit_HtmlMetaAttributeValuesData:HtmlMetaAttributeValuesData()
        Self.jfields_HtmlMetaAttributeValuesData()
        Return Self
    End Method
End Type

Type HtmlMetaAttributeValuesData_S
    Global jinst:HtmlMetaAttributeValuesData_S
    Field instance:HtmlMetaAttributeValuesData

    Function jc:HtmlMetaAttributeValuesData_S()
        If jinst = Null Then
            jinst = New HtmlMetaAttributeValuesData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New HtmlMetaAttributeValuesData.jinit_HtmlMetaAttributeValuesData()
    End Method
    

    Function getInstance:HtmlMetaAttributeValuesData()
        Return HtmlMetaAttributeValuesData_S.jc().instance
    End Function
End Type

