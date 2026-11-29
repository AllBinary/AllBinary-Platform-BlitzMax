' Generated Code Do Not Modify
' package org.allbinary.data.tables.user.address
' juses BasicDataTableInterface JInteger StreetAddress

Interface StreetAddressesEntityInterface Extends BasicDataTableInterface
    Method remove(index:JInteger)
    Method add(address:StreetAddress)
    Method update(address:StreetAddress)
    Method getLastId:String()
    Method getDefault:StreetAddress()
    Method setDefault(value:String)
End Interface

Type StreetAddressesEntityInterface_S
    Global jinst:StreetAddressesEntityInterface_S

    Function jc:StreetAddressesEntityInterface_S()
        If jinst = Null Then
            jinst = New StreetAddressesEntityInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

