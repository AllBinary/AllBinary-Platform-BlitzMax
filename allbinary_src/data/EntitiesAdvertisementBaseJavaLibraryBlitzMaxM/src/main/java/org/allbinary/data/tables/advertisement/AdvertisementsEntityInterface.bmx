' Generated Code Do Not Modify
' package org.allbinary.data.tables.advertisement
' juses BasicDataTableInterface BasicArrayList HashMap

Interface AdvertisementsEntityInterface Extends BasicDataTableInterface
    Method delete_(value:String)
    Method insert(values:BasicArrayList)
    Method update(updatedValues:HashMap)
End Interface

Type AdvertisementsEntityInterface_S
    Global jinst:AdvertisementsEntityInterface_S

    Function jc:AdvertisementsEntityInterface_S()
        If jinst = Null Then
            jinst = New AdvertisementsEntityInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

