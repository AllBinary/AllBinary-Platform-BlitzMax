' Generated Code Do Not Modify
' package org.allbinary.data.tables.advertisement.areas
' juses BasicDataTableInterface BasicArrayList Exception AdvertisementAreaInterface HashMap

Interface AdvertisementAreasEntityInterface Extends BasicDataTableInterface
    Method get:BasicArrayList(storeName:String)
    Method get:AdvertisementAreaInterface(storeName:String, advertisementAreaName:String)
    Method delete_(value:String)
    Method insert(values:BasicArrayList)
    Method update(updatedValues:HashMap)
End Interface

Type AdvertisementAreasEntityInterface_S
    Global jinst:AdvertisementAreasEntityInterface_S

    Function jc:AdvertisementAreasEntityInterface_S()
        If jinst = Null Then
            jinst = New AdvertisementAreasEntityInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

