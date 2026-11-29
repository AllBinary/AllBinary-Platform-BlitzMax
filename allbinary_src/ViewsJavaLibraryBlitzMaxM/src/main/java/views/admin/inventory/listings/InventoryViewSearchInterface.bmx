' Generated Code Do Not Modify
' package views.admin.inventory.listings
' juses Exception

Interface InventoryViewSearchInterface
    Method searchSingleStaticPage:String()
    Method searchSingleDynamicPage:String()
    Method search:String[]()
    Method getProduct:String(product:String)
End Interface

Type InventoryViewSearchInterface_S
    Global jinst:InventoryViewSearchInterface_S

    Function jc:InventoryViewSearchInterface_S()
        If jinst = Null Then
            jinst = New InventoryViewSearchInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

