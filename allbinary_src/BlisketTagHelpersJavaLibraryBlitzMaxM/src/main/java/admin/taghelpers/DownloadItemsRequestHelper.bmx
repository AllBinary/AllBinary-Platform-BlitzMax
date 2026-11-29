' Generated Code Do Not Modify
' package admin.taghelpers
' juses ModifyTable LogUtil DownloadableItem AbTagData HelperTag InventoryItemViewParentTagHelper DownloadableInventoryItemView HashMap PageContext Exception BasicArrayList DownloadItemsEntityFactory LogConfigTypes LogConfigTypeFactory CommonSeps

Type DownloadItemsRequestHelper Extends ModifyTable
    Field logUtil_t:LogUtil
    Field downloadableItem_DownloadItemsRequestHelper_t:DownloadableItem

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_DownloadItemsRequestHelper()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_DownloadItemsRequestHelper:DownloadItemsRequestHelper(hashMap_l:HashMap, pageContext_l:PageContext)
        Self.jinit_ModifyTable()
        Self.jfields_DownloadItemsRequestHelper()
        Local inventoryTag:HelperTag = HelperTag(hashMap_l.get(AbTagData_S.jc().PARENT))
        Local inventoryItemViewParentTagHelper_l:InventoryItemViewParentTagHelper = InventoryItemViewParentTagHelper_S.getInstance()
        Local downloadableInventoryItemView_l:DownloadableInventoryItemView = inventoryItemViewParentTagHelper_l.getDownloadableInventoryItemView(inventoryTag)
        Self.downloadableItem_DownloadItemsRequestHelper_t = downloadableInventoryItemView_l.getDownloadableItem()
        Return Self
    End Method
    

    Method insert:String()
        Try
            Local vector:BasicArrayList = Self.downloadableItem_DownloadItemsRequestHelper_t.toVector()
            DownloadItemsEntityFactory_S.getInstance().getDownloadItemsEntityInstance().insert(vector)
            Local success:String = ("Successfully inserted " + Self.downloadableItem_DownloadItemsRequestHelper_t.getId()) + " into downloaditems table"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGS) Then
                Self.logUtil_t.putF(success, Self, "insert()")
            End If
            Return success
        Catch e:Exception
            Local error:String = ("Failed to insert " + Self.downloadableItem_DownloadItemsRequestHelper_t.getId()) + " into downloaditems table"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "inserts()", e)
            End If
            Return error
        End Try
        Return ""
    End Method
    

    Method delete_:String()
        Try
            DownloadItemsEntityFactory_S.getInstance().getDownloadItemsEntityInstance().delete_(Self.downloadableItem_DownloadItemsRequestHelper_t.getId())
            Local success:String = "Successfully deleted"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGS) Then
                Self.logUtil_t.putF(success, Self, "delete()")
            End If
            Return success
        Catch e:Exception
            Local error:String = "Failed to delete"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "delete()", e)
            End If
            Return error
        End Try
        Return ""
    End Method
    

    Method update:String()
        Try
            Local success:String = "Update Successful"
            Local values:HashMap = Self.downloadableItem_DownloadItemsRequestHelper_t.toHashMap()
            DownloadItemsEntityFactory_S.getInstance().getDownloadItemsEntityInstance().update(values)
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGS) Then
                Self.logUtil_t.putF((Self.downloadableItem_DownloadItemsRequestHelper_t.getId() + CommonSeps_S.getInstance().SPACE) + success, Self, "update()")
            End If
            Return success
        Catch e:Exception
            Local error:String = "Failed to update: " + Self.downloadableItem_DownloadItemsRequestHelper_t.getId()
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "update()", e)
            End If
            Return error
        End Try
        Return ""
    End Method
End Type

Type DownloadItemsRequestHelper_S
    Global jinst:DownloadItemsRequestHelper_S

    Function jc:DownloadItemsRequestHelper_S()
        If jinst = Null Then
            jinst = New DownloadItemsRequestHelper_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

