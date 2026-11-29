' Generated Code Do Not Modify
' package org.allbinary.business.advertisement.campaign
' juses AdvertisementCampaignInterface HashMap AdvertisementCampaignData DynamicObjectData AdvertisementsInterface AdvertisementSearchInterface

Type AdvertisementCampaign Extends JObject Implements AdvertisementCampaignInterface
    Field hashMap_AdvertisementCampaign_t:HashMap
    

    Method jinit_AdvertisementCampaign:AdvertisementCampaign(hashMap_l:HashMap)
        Self.hashMap_AdvertisementCampaign_t = hashMap_l
        Return Self
    End Method
    

    Method getComponent:Object()
        Return Null
    End Method
    

    Method getName:String()
        Return String(Self.hashMap_AdvertisementCampaign_t.get(AdvertisementCampaignData_S.getInstance().NAME))
    End Method
    

    Method setComponentName(name:String)
        Self.hashMap_AdvertisementCampaign_t.put(DynamicObjectData_S.jc().NAME, name)
    End Method
    

    Method setName(name:String)
        Self.hashMap_AdvertisementCampaign_t.put(AdvertisementCampaignData_S.getInstance().NAME, name)
    End Method
    

    Method search:AdvertisementsInterface(advertisementSearchInterface_l:AdvertisementSearchInterface)
        Return Null
    End Method
End Type

Type AdvertisementCampaign_S
    Global jinst:AdvertisementCampaign_S

    Function jc:AdvertisementCampaign_S()
        If jinst = Null Then
            jinst = New AdvertisementCampaign_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

