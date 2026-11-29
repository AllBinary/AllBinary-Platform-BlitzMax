' Generated Code Do Not Modify
' package views.admin.inventory
' juses InventoryItemView ValidationComponentInterface StringUtil BasicItem ItemInterface TransformInfoInterface Exception JBoolean Document Node

Type NewValidationView Extends InventoryItemView Implements ValidationComponentInterface
    

    Method jinit_NewValidationView:NewValidationView(transformInfoInterface_l:TransformInfoInterface)
        Self.jinit_InventoryItemView(transformInfoInterface_l, StringUtil_S.getInstance().EMPTY_STRING)
        Self.itemInterface_t = ItemInterface(New BasicItem.jinit_BasicItem())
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
        Return "Error Creating New Item"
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

