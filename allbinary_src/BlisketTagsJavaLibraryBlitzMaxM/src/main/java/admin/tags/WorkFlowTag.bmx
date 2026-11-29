' Generated Code Do Not Modify
' package admin.tags
' juses TableTag WorkFlowHelperFactory

Type WorkFlowTag Extends TableTag
    

    Method jinit_WorkFlowTag:WorkFlowTag()
        Self.jinit_TableTag()
        Self.setTagHelperFactory(New WorkFlowHelperFactory.jinit_WorkFlowHelperFactory())
        Self.setTagRequestHelperFactory(New WorkFlowHelperFactory.jinit_WorkFlowHelperFactory())
        Return Self
    End Method
End Type

Type WorkFlowTag_S
    Global jinst:WorkFlowTag_S

    Function jc:WorkFlowTag_S()
        If jinst = Null Then
            jinst = New WorkFlowTag_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

