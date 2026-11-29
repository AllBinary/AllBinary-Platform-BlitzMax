' Generated Code Do Not Modify
' package org.allbinary.business.advertisement.area
' juses

Type AdvertisementAreaData Extends JObject
    Field NAME:String
    Field DESCRIPTION:String
    Field CONSTRAINTS:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AdvertisementAreaData()
        Self.NAME = "ADVERTISEMENT_NAME"
        Self.DESCRIPTION = "ADVERTISEMENT_DESCRIPTION"
        Self.CONSTRAINTS = "ADVERTISEMENT_CONSTRAINTS"
    End Method
    

    Method jinit_AdvertisementAreaData:AdvertisementAreaData()
        Self.jfields_AdvertisementAreaData()
        Return Self
    End Method
End Type

Type AdvertisementAreaData_S
    Global jinst:AdvertisementAreaData_S
    Field instance:AdvertisementAreaData

    Function jc:AdvertisementAreaData_S()
        If jinst = Null Then
            jinst = New AdvertisementAreaData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New AdvertisementAreaData.jinit_AdvertisementAreaData()
    End Method
    

    Function getInstance:AdvertisementAreaData()
        Return AdvertisementAreaData_S.jc().instance
    End Function
End Type

