' Generated Code Do Not Modify
' package views.admin.inventory.download
' juses DownloadableInventoryItemView ValidationComponentInterface StringUtil TransformInfoInterface Exception RequestParams HashMap DownloadItemData StringValidationUtil JBoolean InventoryEntityFactory InventoryEntity DownloadItemsEntityFactory DownloadItemsEntity BasicArrayList Document Node StringMaker

Type DeleteFileValidationView Extends DownloadableInventoryItemView Implements ValidationComponentInterface
    Field downloadItemId_DeleteFileValidationView:String
    

    Method jinit_DeleteFileValidationView:DeleteFileValidationView(transformInfoInterface_l:TransformInfoInterface)
        Self.jinit_DownloadableInventoryItemView(transformInfoInterface_l, StringUtil_S.getInstance().EMPTY_STRING)
        Self.getFormData()
        Return Self
    End Method
    

    Method getFormData()
        Local hashMap_l:HashMap = New RequestParams.jinit_RequestParams(Self.request).toHashMap()
        If hashMap_l = Null Then
            Throw New Exception.jinit_Exception("No Request Params Found")
        End If
        Self.id = String(hashMap_l.get(Self.basicItemData_t.ID))
        Self.downloadItemId_DeleteFileValidationView = String(hashMap_l.get(DownloadItemData_S.jc().ID))
    End Method
    

    Method isValid:JBoolean()
        Try
            If (Self.id = Null) Or (Not StringValidationUtil_S.getInstance().isNumber(Self.id)) Then
                Return JBoolean_S.jc().FALSE_
            End If
            Local inventoryEntity_l:InventoryEntity = InventoryEntityFactory_S.getInstance().getInventoryEntityInstance()
            Self.itemInterface_t = inventoryEntity_l.getItem(Self.id)
            If Self.itemInterface_t = Null Then
                Return JBoolean_S.jc().FALSE_
            End If
            Local downloadItemsEntity_l:DownloadItemsEntity = DownloadItemsEntityFactory_S.getInstance().getDownloadItemsEntityInstance()
            Local vector:BasicArrayList = downloadItemsEntity_l.getForItem(Self.id, Self.downloadItemId_DeleteFileValidationView)
            If vector.size() <> 1 Then
                Return JBoolean_S.jc().FALSE_
            End If
            Return JBoolean_S.jc().TRUE_
        Catch e:Exception
            Return JBoolean_S.jc().FALSE_
        End Try
        Return Null
    End Method
    

    Method toValidationInfoDoc:Document()
        Return Null
    End Method
    

    Method toValidationInfoNode:Node(document_l:Document)
        Return Null
    End Method
    

    Method validationInfo:String()
        Try
            Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
            If (Self.id = Null) Or (Not StringValidationUtil_S.getInstance().isNumber(Self.id)) Then
                stringBuffer.append("Id is not valid.<br />")
            End If
            If InventoryEntityFactory_S.getInstance().getInventoryEntityInstance().getItem(Self.id) = Null Then
                stringBuffer.append("Item does not exist.<br />")
            End If
            Local downloadItemsEntity_l:DownloadItemsEntity = DownloadItemsEntityFactory_S.getInstance().getDownloadItemsEntityInstance()
            Local vector:BasicArrayList = downloadItemsEntity_l.getForItem(Self.id, Self.downloadItemId_DeleteFileValidationView)
            If vector.size() = 0 Then
                stringBuffer.append("DownloadItem does not exist.<br />")
            End If
            If vector.size() > 1 Then
                stringBuffer.append("To Many DownloadItems exist.<br />")
            End If
            Return stringBuffer.toString()
        Catch e:Exception
            Return "Unkown Validation Error.<br />"
        End Try
        Return ""
    End Method
    

    Method getTransformInfoInterface:TransformInfoInterface()
        Return Super.getTransformInfoInterface()
    End Method
End Type

Type DeleteFileValidationView_S
    Global jinst:DeleteFileValidationView_S

    Function jc:DeleteFileValidationView_S()
        If jinst = Null Then
            jinst = New DeleteFileValidationView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

