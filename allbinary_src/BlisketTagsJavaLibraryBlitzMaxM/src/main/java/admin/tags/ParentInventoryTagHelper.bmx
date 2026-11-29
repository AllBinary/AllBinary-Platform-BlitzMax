' Generated Code Do Not Modify
' package admin.tags
' juses HelperTag StringMaker Exception Tag

Type ParentInventoryTagHelper Extends JObject

    Method jinit_ParentInventoryTagHelper:ParentInventoryTagHelper()
        Return Self
    End Method
    

    Method isValid(tagClass:Object, parentTag:Tag)
        If parentTag = Null Then
            Throw New Exception.jinit_Exception("Must have parent tag.")
        ElseIf (Not ((HelperTag(parentTag) <> Null))) Then
            Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
            stringBuffer.append("Must have at least a ")
            stringBuffer.append("tags.HelperTag")
            stringBuffer.append(" as parent")
            stringBuffer.append("and not: ")
            stringBuffer.append(JR.className(parentTag))
            Throw New Exception.jinit_Exception(stringBuffer.toString())
        End If
    End Method
End Type

Type ParentInventoryTagHelper_S
    Global jinst:ParentInventoryTagHelper_S
    Field instance:ParentInventoryTagHelper

    Function jc:ParentInventoryTagHelper_S()
        If jinst = Null Then
            jinst = New ParentInventoryTagHelper_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New ParentInventoryTagHelper.jinit_ParentInventoryTagHelper()
    End Method
    

    Function getInstance:ParentInventoryTagHelper()
        Return ParentInventoryTagHelper_S.jc().instance
    End Function
End Type

