' Generated Code Do Not Modify
' package admin.tags
' juses TableTag SpecialItemsHelperFactory SpecialItemsRequestHelperFactory

Type SpecialItemsTag Extends TableTag
    

    Method jinit_SpecialItemsTag:SpecialItemsTag()
        Self.jinit_TableTag()
        Self.setTagHelperFactory(New SpecialItemsHelperFactory.jinit_SpecialItemsHelperFactory())
        Self.setTagRequestHelperFactory(New SpecialItemsRequestHelperFactory.jinit_SpecialItemsRequestHelperFactory())
        Return Self
    End Method
End Type

Type SpecialItemsTag_S
    Global jinst:SpecialItemsTag_S

    Function jc:SpecialItemsTag_S()
        If jinst = Null Then
            jinst = New SpecialItemsTag_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

