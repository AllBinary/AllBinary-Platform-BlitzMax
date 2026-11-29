' Generated Code Do Not Modify
' package tags.transform.info
' juses TableTag TransformInfoHelperFactory

Type TransformInfoTableTag Extends TableTag
    

    Method jinit_TransformInfoTableTag:TransformInfoTableTag()
        Self.jinit_TableTag()
        Self.setTagHelperFactory(New TransformInfoHelperFactory.jinit_TransformInfoHelperFactory())
        Return Self
    End Method
End Type

Type TransformInfoTableTag_S
    Global jinst:TransformInfoTableTag_S

    Function jc:TransformInfoTableTag_S()
        If jinst = Null Then
            jinst = New TransformInfoTableTag_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

