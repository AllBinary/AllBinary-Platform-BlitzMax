' Generated Code Do Not Modify
' package views.admin.inventory.download
' juses DownloadableInventoryItemView ValidationComponentInterface StringUtil BasicItem ItemInterface DownloadableItem TransformInfoInterface Exception JBoolean Document Node

Type NewValidationView Extends DownloadableInventoryItemView Implements ValidationComponentInterface
    

    Method jinit_NewValidationView:NewValidationView(transformInfoInterface_l:TransformInfoInterface)
        Self.jinit_DownloadableInventoryItemView(transformInfoInterface_l, StringUtil_S.getInstance().EMPTY_STRING)
        Self.itemInterface_t = ItemInterface(New BasicItem.jinit_BasicItem())
        Self.downloadableItem_t = New DownloadableItem.jinit_DownloadableItem(Self.itemInterface_t.getId())
        Return Self
    End Method
    

    Method isValid:JBoolean()
        Try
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
        Return "Error Creating New Downloadable Item"
    End Method
    

    Method getTransformInfoInterface:TransformInfoInterface()
        Return Super.getTransformInfoInterface()
    End Method
End Type

Type NewValidationView_S
    Global jinst:NewValidationView_S

    Function jc:NewValidationView_S()
        If jinst = Null Then
            jinst = New NewValidationView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

