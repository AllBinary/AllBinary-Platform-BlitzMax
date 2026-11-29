' Generated Code Do Not Modify
' package org.allbinary.logic.visual.dhtml.html.head.meta
' juses HtmlMetaAttributeData

Type HtmlMetaAttributeDataFactory Extends JObject
    Field NAME:HtmlMetaAttributeData
    Field HTTP_EQUIV:HtmlMetaAttributeData
    Field CONTENT:HtmlMetaAttributeData

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_HtmlMetaAttributeDataFactory()
        Self.NAME = New HtmlMetaAttributeData.jinit_HtmlMetaAttributeData(0, "HTMLMETA_ATTRIBUTE_NAME")
        Self.HTTP_EQUIV = New HtmlMetaAttributeData.jinit_HtmlMetaAttributeData(1, "HTMLMETA_ATTRIBUTE_HTTPEQUIV")
        Self.CONTENT = New HtmlMetaAttributeData.jinit_HtmlMetaAttributeData(2, "HTMLMETA_ATTRIBUTE_CONTENT")
    End Method
    

    Method jinit_HtmlMetaAttributeDataFactory:HtmlMetaAttributeDataFactory()
        Self.jfields_HtmlMetaAttributeDataFactory()
        Return Self
    End Method
End Type

Type HtmlMetaAttributeDataFactory_S
    Global jinst:HtmlMetaAttributeDataFactory_S
    Field instance:HtmlMetaAttributeDataFactory

    Function jc:HtmlMetaAttributeDataFactory_S()
        If jinst = Null Then
            jinst = New HtmlMetaAttributeDataFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New HtmlMetaAttributeDataFactory.jinit_HtmlMetaAttributeDataFactory()
    End Method
    

    Function getInstance:HtmlMetaAttributeDataFactory()
        Return HtmlMetaAttributeDataFactory_S.jc().instance
    End Function
End Type

