' Generated Code Do Not Modify
' package admin.tags
' juses TableTag InventoryHelperFactory InventoryRequestHelperFactory GLOBALS2 Tag ParentInventoryTagHelper AbTagData StoreFrontData AbResponseHandler Exception JspTagException

Type InventoryTag Extends TableTag
    Field storeName_InventoryTag:String
    

    Method jinit_InventoryTag:InventoryTag()
        Self.jinit_TableTag()
        Self.setTagHelperFactory(New InventoryHelperFactory.jinit_InventoryHelperFactory())
        Self.setTagRequestHelperFactory(New InventoryRequestHelperFactory.jinit_InventoryRequestHelperFactory())
        Return Self
    End Method
    

    Method setStoreName(value:String)
        Self.storeName_InventoryTag = value
    End Method
    

    Method doStartTag:Int()
        Try
            If Self.isEnabled() Then
                If Self.getCommand() <> Null Then
                    If (((Self.getCommand().compareTo(GLOBALS2_S.jc().BACKUP) <> 0) And (Self.getCommand().compareTo(GLOBALS2_S.jc().RESTORE) <> 0)) And (Self.getCommand().compareTo(Self.commonStrings_t.CREATE) <> 0)) And (Self.getCommand().compareTo(Self.commonStrings_t.DROP) <> 0) Then
                        Local parentTag:Tag = Self.getParent()
                        ParentInventoryTagHelper_S.getInstance().isValid(Self, parentTag)
                        Self.getPropertiesHashMap().put(AbTagData_S.jc().PARENT, parentTag)
                        Self.getPropertiesHashMap().put(StoreFrontData_S.getInstance().NAME, Self.storeName_InventoryTag)
                    End If
                    Return Super.doStartTag()
                End If
            End If
            Return TableTag_S.jc().SKIP_BODY
        Catch e:Exception
            AbResponseHandler_S.sendJspTagRedirect(Self.pageContext, e)
            Return TableTag_S.jc().SKIP_BODY
        End Try
        Return 0
    End Method
End Type

Type InventoryTag_S
    Global jinst:InventoryTag_S

    Function jc:InventoryTag_S()
        If jinst = Null Then
            jinst = New InventoryTag_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

