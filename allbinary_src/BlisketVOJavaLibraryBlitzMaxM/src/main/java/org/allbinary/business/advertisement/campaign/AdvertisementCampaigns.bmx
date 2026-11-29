' Generated Code Do Not Modify
' package org.allbinary.business.advertisement.campaign
' juses AdvertisementCampaignsInterface BasicArrayList AdvertisementInterface AdvertisementsInterface AdvertisementSearchInterface

Type AdvertisementCampaigns Extends JObject Implements AdvertisementCampaignsInterface
    Field advertisementsVector_AdvertisementCampaigns:BasicArrayList
    

    Method jinit_AdvertisementCampaigns:AdvertisementCampaigns(vector:BasicArrayList)
        Self.advertisementsVector_AdvertisementCampaigns = Self.advertisementsVector_AdvertisementCampaigns
        Return Self
    End Method
    

    Method add(advertisementInterface_l:AdvertisementInterface)
        Self.advertisementsVector_AdvertisementCampaigns.add(advertisementInterface_l)
    End Method
    

    Method get:AdvertisementInterface(index:Int)
        Return AdvertisementInterface(Self.advertisementsVector_AdvertisementCampaigns.get(index))
    End Method
    

    Method size:Int()
        Return Self.advertisementsVector_AdvertisementCampaigns.size()
    End Method
    

    Method isEnabled:Int()
        Return True
    End Method
    

    Method search:AdvertisementsInterface(advertisementSearchInterface_l:AdvertisementSearchInterface)
        Return Null
    End Method
End Type

Type AdvertisementCampaigns_S
    Global jinst:AdvertisementCampaigns_S

    Function jc:AdvertisementCampaigns_S()
        If jinst = Null Then
            jinst = New AdvertisementCampaigns_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

