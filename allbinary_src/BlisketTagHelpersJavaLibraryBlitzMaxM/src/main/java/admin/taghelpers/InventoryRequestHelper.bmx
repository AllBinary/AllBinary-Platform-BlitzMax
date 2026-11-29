' Generated Code Do Not Modify
' package admin.taghelpers
' juses ModifyTable LogUtil BasicItemData ItemInterface AbTagData HelperTag InventoryItemViewParentTagHelper InventoryItemView HashMap PageContext Exception TableMappingInterface BasicArrayList InventoryEntityFactory LogConfigTypes LogConfigTypeFactory StringMaker

Type InventoryRequestHelper Extends ModifyTable
    Field logUtil_t:LogUtil
    Field basicItemData_t:BasicItemData
    Field itemInterface_InventoryRequestHelper_t:ItemInterface

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_InventoryRequestHelper()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.basicItemData_t = BasicItemData_S.getInstance()
    End Method
    

    Method jinit_InventoryRequestHelper:InventoryRequestHelper(propertiesHashMap:HashMap, pageContext_l:PageContext)
        Self.jinit_ModifyTable()
        Self.jfields_InventoryRequestHelper()
        Local inventoryTag:HelperTag = HelperTag(propertiesHashMap.get(AbTagData_S.jc().PARENT))
        Local itemView:InventoryItemView = InventoryItemViewParentTagHelper_S.getInstance().getInventoryItemView(inventoryTag)
        Self.itemInterface_InventoryRequestHelper_t = itemView.getItemInterface()
        Return Self
    End Method
    

    Method insert:String()
        Try
            Local dataMappingInterface:TableMappingInterface = TableMappingInterface(Self.getItemInterface())
            Local values:BasicArrayList = dataMappingInterface.toVector()
            InventoryEntityFactory_S.getInstance().getInventoryEntityInstance().insert(values)
            Local success:String = "Successfully Added Product"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGS) Then
                Self.logUtil_t.putF(success, Self, "insert()")
            End If
            Return success
        Catch e:Exception
            Local error:String = "Failed to add item to Inventory"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "insert()", e)
            End If
            Return error
        End Try
        Return ""
    End Method
    

    Method delete_:String()
        Try
            Local dataMappingInterface:TableMappingInterface = TableMappingInterface(Self.getItemInterface())
            Local id:String = String(dataMappingInterface.getKey())
            InventoryEntityFactory_S.getInstance().getInventoryEntityInstance().deleteWhere(Self.basicItemData_t.ID, id)
            Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
            stringBuffer.append("Successfully Removed the item with ")
            stringBuffer.append(Self.basicItemData_t.ID)
            stringBuffer.append("=")
            stringBuffer.append(id)
            stringBuffer.append(" from to the Inventory table")
            Local success:String = stringBuffer.toString()
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGS) Then
                Self.logUtil_t.putF(success, Self, Self.tagStrings_t.DO_START_TAG)
            End If
            Return success
        Catch e:Exception
            Local error:String = "Failed to remove item with from Inventory"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, Self.tagStrings_t.DO_START_TAG, e)
            End If
            Return error
        End Try
        Return ""
    End Method
    

    Method update:String()
        Try
            Self.delete_()
            Self.insert()
            Local success:String = "Item Successfully Updated"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGS) Then
                Self.logUtil_t.putF(success, Self, "update()")
            End If
            Return success
        Catch e:Exception
            Local error:String = "Failed To Update Item"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "update()", e)
            End If
            Return error
        End Try
        Return ""
    End Method
    

    Method getItemInterface:ItemInterface()
        Return Self.itemInterface_InventoryRequestHelper_t
    End Method
End Type

Type InventoryRequestHelper_S
    Global jinst:InventoryRequestHelper_S

    Function jc:InventoryRequestHelper_S()
        If jinst = Null Then
            jinst = New InventoryRequestHelper_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

