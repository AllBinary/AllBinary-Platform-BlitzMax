' Generated Code Do Not Modify
' package views.generic.inventory
' juses InventorySearch SearchRequest JBoolean Document Node

Type AutoSearchValidationInventoryView Extends InventorySearch
    

    Method jinit_AutoSearchValidationInventoryView:AutoSearchValidationInventoryView(searchRequest_l:SearchRequest)
        Self.jinit_InventorySearch(searchRequest_l)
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
End Type

Type AutoSearchValidationInventoryView_S
    Global jinst:AutoSearchValidationInventoryView_S

    Function jc:AutoSearchValidationInventoryView_S()
        If jinst = Null Then
            jinst = New AutoSearchValidationInventoryView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

