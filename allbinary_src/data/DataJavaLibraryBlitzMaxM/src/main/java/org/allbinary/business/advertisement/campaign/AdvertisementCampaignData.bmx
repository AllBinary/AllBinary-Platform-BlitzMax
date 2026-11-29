' Generated Code Do Not Modify
' package org.allbinary.business.advertisement.campaign
' juses

Type AdvertisementCampaignData Extends JObject
    Field NAME:String
    Field DESCRIPTION:String
    Field CONFIG:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AdvertisementCampaignData()
        Self.NAME = "ADVERTISEMENTCAMPAIGN_NAME"
        Self.DESCRIPTION = "ADVERTISEMENTCAMPAIGN_DESCRIPTION"
        Self.CONFIG = "ADVERTISEMENTCAMPAIGN_CONFIG"
    End Method
    

    Method jinit_AdvertisementCampaignData:AdvertisementCampaignData()
        Self.jfields_AdvertisementCampaignData()
        Return Self
    End Method
End Type

Type AdvertisementCampaignData_S
    Global jinst:AdvertisementCampaignData_S
    Field instance:AdvertisementCampaignData

    Function jc:AdvertisementCampaignData_S()
        If jinst = Null Then
            jinst = New AdvertisementCampaignData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New AdvertisementCampaignData.jinit_AdvertisementCampaignData()
    End Method
    

    Function getInstance:AdvertisementCampaignData()
        Return AdvertisementCampaignData_S.jc().instance
    End Function
End Type

