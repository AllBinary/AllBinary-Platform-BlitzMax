' Generated Code Do Not Modify
' package org.allbinary.data.tables.user.address.billing
' juses StreetAddressesEntity

Type BillingAddressesEntity Extends StreetAddressesEntity
    Field TABLENAME_BillingAddressesEntity:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BillingAddressesEntity()
        Self.TABLENAME_BillingAddressesEntity = "billing"
    End Method
    

    Method jinit_BillingAddressesEntity:BillingAddressesEntity(userName:String)
        Self.jinit_StreetAddressesEntity(userName)
        Self.jfields_BillingAddressesEntity()
        Self.setTableName(Self.TABLENAME_BillingAddressesEntity)
        Return Self
    End Method
End Type

Type BillingAddressesEntity_S
    Global jinst:BillingAddressesEntity_S

    Function jc:BillingAddressesEntity_S()
        If jinst = Null Then
            jinst = New BillingAddressesEntity_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

