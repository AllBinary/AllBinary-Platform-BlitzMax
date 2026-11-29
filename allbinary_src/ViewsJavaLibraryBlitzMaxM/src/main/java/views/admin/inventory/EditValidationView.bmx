' Generated Code Do Not Modify
' package views.admin.inventory
' juses InventoryItemView ValidationComponentInterface StringUtil TransformInfoInterface Exception RequestParams HashMap StringValidationUtil JBoolean InventoryEntityFactory JInteger DownloadItemsEntityFactory DownloadItemsEntity Document Node StringMaker MoneyException

Type EditValidationView Extends InventoryItemView Implements ValidationComponentInterface
    Field id_EditValidationView:String
    

    Method jinit_EditValidationView:EditValidationView(transformInfoInterface_l:TransformInfoInterface)
        Self.jinit_InventoryItemView(transformInfoInterface_l, StringUtil_S.getInstance().EMPTY_STRING)
        Self.getFormData()
        Return Self
    End Method
    

    Method getFormData()
        Local hashMap_l:HashMap = New RequestParams.jinit_RequestParams(Self.request).toHashMap()
        If hashMap_l = Null Then
            Throw New Exception.jinit_Exception("No Request Params Found")
        End If
        Self.id_EditValidationView = String(hashMap_l.get(Self.basicItemData_t.ID))
    End Method
    

    Method isValid:JBoolean()
        If (Self.id_EditValidationView = Null) Or (Not StringValidationUtil_S.getInstance().isNumber(Self.id_EditValidationView)) Then
            Return JBoolean_S.jc().FALSE_
        End If
        Self.itemInterface_t = InventoryEntityFactory_S.getInstance().getInventoryEntityInstance().getItem(Self.id_EditValidationView)
        If Self.itemInterface_t = Null Then
            Return JBoolean_S.jc().FALSE_
        End If
        Local downloadable:Int = JInteger_S.parseInt(Self.itemInterface_t.getDownloads())
        If downloadable <> 0 Then
            Local downloadItemsEntity_l:DownloadItemsEntity = DownloadItemsEntityFactory_S.getInstance().getDownloadItemsEntityInstance()
            Self.downloadableItemVector = downloadItemsEntity_l.getForItem(Self.itemInterface_t.getId())
        End If
        Return JBoolean_S.jc().TRUE_
    End Method
    

    Method toValidationInfoDoc:Document()
        Return Null
    End Method
    

    Method toValidationInfoNode:Node(document_l:Document)
        Return Null
    End Method
    

    Method validationInfo:String()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        If (Self.id_EditValidationView = Null) Or (Not StringValidationUtil_S.getInstance().isNumber(Self.id_EditValidationView)) Then
            stringBuffer.append("Id is not valid.<br />")
        End If
        If InventoryEntityFactory_S.getInstance().getInventoryEntityInstance().getItem(Self.id_EditValidationView) = Null Then
            stringBuffer.append("Item does not exist.<br />")
        End If
        Return stringBuffer.toString()
    End Method
    

    Method getTransformInfoInterface:TransformInfoInterface()
        Return Super.getTransformInfoInterface()
    End Method
End Type

Type EditValidationView_S
    Global jinst:EditValidationView_S

    Function jc:EditValidationView_S()
        If jinst = Null Then
            jinst = New EditValidationView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

