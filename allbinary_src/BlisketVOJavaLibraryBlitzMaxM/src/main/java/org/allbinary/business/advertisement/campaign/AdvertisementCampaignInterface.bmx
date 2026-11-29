' Generated Code Do Not Modify
' package org.allbinary.business.advertisement.campaign
' juses AdvertisementsInterface AdvertisementSearchInterface

Interface AdvertisementCampaignInterface
    Method getName:String()
    Method getComponent:Object()
    Method setName(name:String)
    Method setComponentName(name:String)
    Method search:AdvertisementsInterface(advertisementSearchInterface_l:AdvertisementSearchInterface)
End Interface

Type AdvertisementCampaignInterface_S
    Global jinst:AdvertisementCampaignInterface_S

    Function jc:AdvertisementCampaignInterface_S()
        If jinst = Null Then
            jinst = New AdvertisementCampaignInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

