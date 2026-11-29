' Generated Code Do Not Modify
' package views.admin.inventory.listings
' juses Exception

Interface ProductListingInterface
    Method generateAll:String()
    Method generateAll:String(storeName:String)
End Interface

Type ProductListingInterface_S
    Global jinst:ProductListingInterface_S

    Function jc:ProductListingInterface_S()
        If jinst = Null Then
            jinst = New ProductListingInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

