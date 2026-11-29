' Generated Code Do Not Modify
' package org.allbinary.data.tables.user.address.shipping
' juses StreetAddressesEntity

Type ShippingAddressesEntity Extends StreetAddressesEntity
    Field TABLENAME_ShippingAddressesEntity:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ShippingAddressesEntity()
        Self.TABLENAME_ShippingAddressesEntity = "shipping"
    End Method
    

    Method jinit_ShippingAddressesEntity:ShippingAddressesEntity(userName:String)
        Self.jinit_StreetAddressesEntity(userName)
        Self.jfields_ShippingAddressesEntity()
        Self.setTableName(Self.TABLENAME_ShippingAddressesEntity)
        Return Self
    End Method
End Type

Type ShippingAddressesEntity_S
    Global jinst:ShippingAddressesEntity_S

    Function jc:ShippingAddressesEntity_S()
        If jinst = Null Then
            jinst = New ShippingAddressesEntity_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

