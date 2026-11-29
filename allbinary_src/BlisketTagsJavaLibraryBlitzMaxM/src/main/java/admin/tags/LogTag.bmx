' Generated Code Do Not Modify
' package admin.tags
' juses TableTag LogHelperFactory

Type LogTag Extends TableTag
    

    Method jinit_LogTag:LogTag()
        Self.jinit_TableTag()
        Self.setTagHelperFactory(New LogHelperFactory.jinit_LogHelperFactory())
        Self.setTagRequestHelperFactory(New LogHelperFactory.jinit_LogHelperFactory())
        Return Self
    End Method
End Type

Type LogTag_S
    Global jinst:LogTag_S

    Function jc:LogTag_S()
        If jinst = Null Then
            jinst = New LogTag_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

