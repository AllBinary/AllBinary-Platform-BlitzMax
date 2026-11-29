' Generated Code Do Not Modify
' package admin.tags
' juses TableTag HashMap BasicOptionItemsHelperFactory BasicOptionItemsRequestHelperFactory

Type BasicOptionItemsTag Extends TableTag
    Field propertiesHashMap_BasicOptionItemsTag:HashMap
    

    Method jinit_BasicOptionItemsTag:BasicOptionItemsTag()
        Self.jinit_TableTag()
        Self.setTagHelperFactory(New BasicOptionItemsHelperFactory.jinit_BasicOptionItemsHelperFactory())
        Self.setTagRequestHelperFactory(New BasicOptionItemsRequestHelperFactory.jinit_BasicOptionItemsRequestHelperFactory())
        Return Self
    End Method
End Type

Type BasicOptionItemsTag_S
    Global jinst:BasicOptionItemsTag_S

    Function jc:BasicOptionItemsTag_S()
        If jinst = Null Then
            jinst = New BasicOptionItemsTag_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

