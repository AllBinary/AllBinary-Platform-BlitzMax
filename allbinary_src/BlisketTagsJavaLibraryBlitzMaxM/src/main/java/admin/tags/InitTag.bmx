' Generated Code Do Not Modify
' package admin.tags
' juses TableTag InitHelperFactory

Type InitTag Extends TableTag
    

    Method jinit_InitTag:InitTag()
        Self.jinit_TableTag()
        Self.setTagHelperFactory(New InitHelperFactory.jinit_InitHelperFactory())
        Self.setTagRequestHelperFactory(New InitHelperFactory.jinit_InitHelperFactory())
        Return Self
    End Method
End Type

Type InitTag_S
    Global jinst:InitTag_S

    Function jc:InitTag_S()
        If jinst = Null Then
            jinst = New InitTag_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

