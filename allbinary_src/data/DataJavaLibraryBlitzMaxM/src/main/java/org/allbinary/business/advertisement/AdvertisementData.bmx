' Generated Code Do Not Modify
' package org.allbinary.business.advertisement
' juses

Type AdvertisementData Extends JObject
    Field NAME:String
    Field DESCRIPTION:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AdvertisementData()
        Self.NAME = "ADVERTISEMENT_NAME"
        Self.DESCRIPTION = "ADVERTISEMENT_DESCRIPTION"
    End Method
    

    Method jinit_AdvertisementData:AdvertisementData()
        Self.jfields_AdvertisementData()
        Return Self
    End Method
End Type

Type AdvertisementData_S
    Global jinst:AdvertisementData_S
    Field instance:AdvertisementData

    Function jc:AdvertisementData_S()
        If jinst = Null Then
            jinst = New AdvertisementData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New AdvertisementData.jinit_AdvertisementData()
    End Method
    

    Function getInstance:AdvertisementData()
        Return AdvertisementData_S.jc().instance
    End Function
End Type

