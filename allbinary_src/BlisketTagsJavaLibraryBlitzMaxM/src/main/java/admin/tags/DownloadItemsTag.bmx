' Generated Code Do Not Modify
' package admin.tags
' juses TableTag DownloadItemsHelperFactory DownloadItemsRequestHelperFactory GLOBALS2 Tag ParentInventoryTagHelper AbTagData AbResponseHandler Exception JspTagException

Type DownloadItemsTag Extends TableTag
    

    Method jinit_DownloadItemsTag:DownloadItemsTag()
        Self.jinit_TableTag()
        Self.setTagHelperFactory(New DownloadItemsHelperFactory.jinit_DownloadItemsHelperFactory())
        Self.setTagRequestHelperFactory(New DownloadItemsRequestHelperFactory.jinit_DownloadItemsRequestHelperFactory())
        Return Self
    End Method
    

    Method doStartTag:Int()
        Try
            If Self.isEnabled() Then
                If Self.getCommand() <> Null Then
                    If (((Self.getCommand().compareTo(GLOBALS2_S.jc().BACKUP) <> 0) And (Self.getCommand().compareTo(GLOBALS2_S.jc().RESTORE) <> 0)) And (Self.getCommand().compareTo(Self.commonStrings_t.CREATE) <> 0)) And (Self.getCommand().compareTo(Self.commonStrings_t.DROP) <> 0) Then
                        Local parentTag:Tag = Self.getParent()
                        ParentInventoryTagHelper_S.getInstance().isValid(Self, parentTag)
                        Self.getPropertiesHashMap().put(AbTagData_S.jc().PARENT, parentTag)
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

Type DownloadItemsTag_S
    Global jinst:DownloadItemsTag_S

    Function jc:DownloadItemsTag_S()
        If jinst = Null Then
            jinst = New DownloadItemsTag_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

