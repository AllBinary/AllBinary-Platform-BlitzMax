' Generated Code Do Not Modify
' package org.allbinary.business.advertisement.campaign
' juses AdvertisementInterface

Interface AdvertisementCampaignsInterface
    Method add(advertisementInterface_l:AdvertisementInterface)
    Method get:AdvertisementInterface(index:Int)
    Method size:Int()
    Method isEnabled:Int()
End Interface

Type AdvertisementCampaignsInterface_S
    Global jinst:AdvertisementCampaignsInterface_S

    Function jc:AdvertisementCampaignsInterface_S()
        If jinst = Null Then
            jinst = New AdvertisementCampaignsInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

