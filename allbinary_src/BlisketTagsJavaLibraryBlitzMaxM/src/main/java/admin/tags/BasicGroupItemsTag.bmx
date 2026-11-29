' Generated Code Do Not Modify
' package admin.tags
' juses TableTag HashMap BasicGroupItemsHelperFactory BasicGroupItemsRequestHelperFactory

Type BasicGroupItemsTag Extends TableTag
    Field propertiesHashMap_BasicGroupItemsTag:HashMap
    

    Method jinit_BasicGroupItemsTag:BasicGroupItemsTag()
        Self.jinit_TableTag()
        Self.setTagHelperFactory(New BasicGroupItemsHelperFactory.jinit_BasicGroupItemsHelperFactory())
        Self.setTagRequestHelperFactory(New BasicGroupItemsRequestHelperFactory.jinit_BasicGroupItemsRequestHelperFactory())
        Return Self
    End Method
End Type

Type BasicGroupItemsTag_S
    Global jinst:BasicGroupItemsTag_S

    Function jc:BasicGroupItemsTag_S()
        If jinst = Null Then
            jinst = New BasicGroupItemsTag_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

