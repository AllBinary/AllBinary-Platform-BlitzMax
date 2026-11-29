' Generated Code Do Not Modify
' package admin.tags
' juses TableTag UpdateOrderHelperFactory

Type UpdateOrderTag Extends TableTag
    

    Method jinit_UpdateOrderTag:UpdateOrderTag()
        Self.jinit_TableTag()
        Self.setTagHelperFactory(New UpdateOrderHelperFactory.jinit_UpdateOrderHelperFactory())
        Self.setTagRequestHelperFactory(New UpdateOrderHelperFactory.jinit_UpdateOrderHelperFactory())
        Return Self
    End Method
End Type

Type UpdateOrderTag_S
    Global jinst:UpdateOrderTag_S

    Function jc:UpdateOrderTag_S()
        If jinst = Null Then
            jinst = New UpdateOrderTag_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

