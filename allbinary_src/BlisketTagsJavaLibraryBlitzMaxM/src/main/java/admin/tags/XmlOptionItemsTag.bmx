' Generated Code Do Not Modify
' package admin.tags
' juses TableTag XmlOptionItemsHelperFactory XmlOptionItemsRequestHelperFactory

Type XmlOptionItemsTag Extends TableTag
    

    Method jinit_XmlOptionItemsTag:XmlOptionItemsTag()
        Self.jinit_TableTag()
        Self.setTagHelperFactory(New XmlOptionItemsHelperFactory.jinit_XmlOptionItemsHelperFactory())
        Self.setTagRequestHelperFactory(New XmlOptionItemsRequestHelperFactory.jinit_XmlOptionItemsRequestHelperFactory())
        Return Self
    End Method
End Type

Type XmlOptionItemsTag_S
    Global jinst:XmlOptionItemsTag_S

    Function jc:XmlOptionItemsTag_S()
        If jinst = Null Then
            jinst = New XmlOptionItemsTag_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

