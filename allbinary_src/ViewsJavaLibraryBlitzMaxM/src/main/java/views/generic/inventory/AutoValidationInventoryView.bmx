' Generated Code Do Not Modify
' package views.generic.inventory
' juses InventoryView ValidationComponentInterface TransformInfoInterface Exception JBoolean Document Node

Type AutoValidationInventoryView Extends InventoryView Implements ValidationComponentInterface
    

    Method jinit_AutoValidationInventoryView:AutoValidationInventoryView(transformInfoInterface_l:TransformInfoInterface)
        Self.jinit_InventoryView(transformInfoInterface_l)
        Return Self
    End Method
    

    Method isValid:JBoolean()
        Return JBoolean_S.jc().TRUE_
    End Method
    

    Method toValidationInfoDoc:Document()
        Return Null
    End Method
    

    Method toValidationInfoNode:Node(document_l:Document)
        Return Null
    End Method
    

    Method validationInfo:String()
        Return ""
    End Method
    

    Method getTransformInfoInterface:TransformInfoInterface()
        Return Super.getTransformInfoInterface()
    End Method
End Type

Type AutoValidationInventoryView_S
    Global jinst:AutoValidationInventoryView_S

    Function jc:AutoValidationInventoryView_S()
        If jinst = Null Then
            jinst = New AutoValidationInventoryView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

