' Generated Code Do Not Modify
' package org.allbinary.business.advertisement.area
' juses AdvertisementAreaConstraintsInterface

Interface AdvertisementAreaInterface
    Method getName:String()
    Method getStoreName:String()
    Method getDescription:String()
    Method getConstraints:AdvertisementAreaConstraintsInterface()
    Method getCampaign:String()
    Method setName(name:String)
    Method setStoreName(storeName:String)
    Method setDescription(description:String)
    Method setConstraints(advertisementConstraintsInterface:AdvertisementAreaConstraintsInterface)
    Method setCampaign(campaign:String)
End Interface

Type AdvertisementAreaInterface_S
    Global jinst:AdvertisementAreaInterface_S

    Function jc:AdvertisementAreaInterface_S()
        If jinst = Null Then
            jinst = New AdvertisementAreaInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

