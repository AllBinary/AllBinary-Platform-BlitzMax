' Generated Code Do Not Modify
' package admin.taghelpers
' juses Exception ValidationViewHelper TransformInterface InventoryItemView StringMaker HelperTag DownloadableInventoryItemView RequestMapInterface

Type InventoryItemViewParentTagHelper Extends JObject

    Method jinit_InventoryItemViewParentTagHelper:InventoryItemViewParentTagHelper()
        Return Self
    End Method
    

    Method getInventoryItemView:InventoryItemView(inventoryTag:HelperTag)
        If inventoryTag <> Null Then
            Self.checkForValidationViewHelper(inventoryTag.getHelper())
            Local validationViewHelper_l:ValidationViewHelper = ValidationViewHelper(inventoryTag.getHelper())
            Local viewObject:TransformInterface = validationViewHelper_l.getViewObject()
            If viewObject.getTypeId() <> InventoryItemView_S.jc().TYPE_ID Then
                Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
                stringBuffer.append("Must have ")
                stringBuffer.append("InventoryItemView and not: ")
                stringBuffer.append(JR.className(inventoryTag.getHelper()))
                Throw New Exception.jinit_Exception(stringBuffer.toString())
            End If
            Return InventoryItemView(viewObject)
        Else
            Throw New Exception.jinit_Exception("Must have parent tag.")
        End If
        Return Null
    End Method
    

    Method getDownloadableInventoryItemView:DownloadableInventoryItemView(inventoryTag:HelperTag)
        If inventoryTag <> Null Then
            Self.checkForValidationViewHelper(inventoryTag.getHelper())
            Local validationViewHelper_l:ValidationViewHelper = ValidationViewHelper(inventoryTag.getHelper())
            Local viewObject:TransformInterface = validationViewHelper_l.getViewObject()
            If viewObject.getTypeId() <> DownloadableInventoryItemView_S.jc().TYPE_ID Then
                Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
                stringBuffer.append("Must have ")
                stringBuffer.append("DownloadableInventoryItemView and not: ")
                stringBuffer.append(JR.className(inventoryTag.getHelper()))
                Throw New Exception.jinit_Exception(stringBuffer.toString())
            End If
            Return DownloadableInventoryItemView(viewObject)
        Else
            Throw New Exception.jinit_Exception("Must have parent tag.")
        End If
        Return Null
    End Method
    

    Method getRequestMapInterface:RequestMapInterface(inventoryTag:HelperTag)
        If inventoryTag <> Null Then
            Self.checkForValidationViewHelper(inventoryTag.getHelper())
            Local validationViewHelper_l:ValidationViewHelper = ValidationViewHelper(inventoryTag.getHelper())
            Local viewObject:TransformInterface = validationViewHelper_l.getViewObject()
            If (viewObject.getTypeId() <> InventoryItemView_S.jc().TYPE_ID) And (viewObject.getTypeId() <> DownloadableInventoryItemView_S.jc().TYPE_ID) Then
                Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
                stringBuffer.append("Must have ")
                stringBuffer.append("specific TYPE_ID and not: ")
                stringBuffer.append(JR.className(inventoryTag.getHelper()))
                Throw New Exception.jinit_Exception(stringBuffer.toString())
            End If
            Return RequestMapInterface(viewObject)
        Else
            Throw New Exception.jinit_Exception("Must have parent tag.")
        End If
        Return Null
    End Method
    

    Method checkForValidationViewHelper(helperObject:Object)
        If (Not ((ValidationViewHelper(helperObject) <> Null))) Then
            Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
            stringBuffer.append("Must have ")
            stringBuffer.append("ValidationViewHelper")
            stringBuffer.append("and not: ")
            stringBuffer.append(JR.className(helperObject))
            Throw New Exception.jinit_Exception(stringBuffer.toString())
        End If
    End Method
End Type

Type InventoryItemViewParentTagHelper_S
    Global jinst:InventoryItemViewParentTagHelper_S
    Field instance:InventoryItemViewParentTagHelper

    Function jc:InventoryItemViewParentTagHelper_S()
        If jinst = Null Then
            jinst = New InventoryItemViewParentTagHelper_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New InventoryItemViewParentTagHelper.jinit_InventoryItemViewParentTagHelper()
    End Method
    

    Function getInstance:InventoryItemViewParentTagHelper()
        Return InventoryItemViewParentTagHelper_S.jc().instance
    End Function
End Type

