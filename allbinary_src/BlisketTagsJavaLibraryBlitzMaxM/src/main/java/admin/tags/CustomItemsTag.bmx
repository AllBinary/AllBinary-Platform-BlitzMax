' Generated Code Do Not Modify
' package admin.tags
' juses TableTag CustomItemsHelperFactory CustomItemsRequestHelperFactory

Type CustomItemsTag Extends TableTag
    

    Method jinit_CustomItemsTag:CustomItemsTag()
        Self.jinit_TableTag()
        Self.setTagHelperFactory(New CustomItemsHelperFactory.jinit_CustomItemsHelperFactory())
        Self.setTagRequestHelperFactory(New CustomItemsRequestHelperFactory.jinit_CustomItemsRequestHelperFactory())
        Return Self
    End Method
End Type

Type CustomItemsTag_S
    Global jinst:CustomItemsTag_S

    Function jc:CustomItemsTag_S()
        If jinst = Null Then
            jinst = New CustomItemsTag_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

