' Generated Code Do Not Modify
' package org.allbinary.business.advertisement.area
' juses AdvertisementAreaInterface AdvertisementAreaConstraintsInterface AdvertisementAreaData StoreFrontData DomDocumentHelper Document AdvertisementAreaConstraints AdvertisementCampaignData HashMap Exception

Type AdvertisementArea Extends JObject Implements AdvertisementAreaInterface
    Field name_AdvertisementArea:String
    Field storeName_AdvertisementArea:String
    Field description_AdvertisementArea:String
    Field advertisementAreaConstraintsInterface_AdvertisementArea_t:AdvertisementAreaConstraintsInterface
    Field campaign_AdvertisementArea:String
    

    Method jinit_AdvertisementArea:AdvertisementArea(hashMap_l:HashMap)
        Self.name_AdvertisementArea = String(hashMap_l.get(AdvertisementAreaData_S.getInstance().NAME))
        Self.storeName_AdvertisementArea = String(hashMap_l.get(StoreFrontData_S.getInstance().NAME))
        Self.description_AdvertisementArea = String(hashMap_l.get(AdvertisementAreaData_S.getInstance().DESCRIPTION))
        Local constraintsDomString:String = String(hashMap_l.get(AdvertisementAreaData_S.getInstance().CONSTRAINTS))
        Local document_l:Document = DomDocumentHelper_S.create(constraintsDomString)
        Self.advertisementAreaConstraintsInterface_AdvertisementArea_t = New AdvertisementAreaConstraints.jinit_AdvertisementAreaConstraints(document_l)
        Self.campaign_AdvertisementArea = String(hashMap_l.get(AdvertisementCampaignData_S.getInstance().NAME))
        Return Self
    End Method
    

    Method getName:String()
        Return Self.name_AdvertisementArea
    End Method
    

    Method getStoreName:String()
        Return Self.storeName_AdvertisementArea
    End Method
    

    Method getDescription:String()
        Return Self.description_AdvertisementArea
    End Method
    

    Method getConstraints:AdvertisementAreaConstraintsInterface()
        Return Self.advertisementAreaConstraintsInterface_AdvertisementArea_t
    End Method
    

    Method getCampaign:String()
        Return Self.campaign_AdvertisementArea
    End Method
    

    Method setName(name:String)
        Self.name_AdvertisementArea = name
    End Method
    

    Method setStoreName(storeName:String)
        Self.storeName_AdvertisementArea = storeName
    End Method
    

    Method setDescription(description:String)
        Self.description_AdvertisementArea = description
    End Method
    

    Method setConstraints(advertisementConstraintsInterface:AdvertisementAreaConstraintsInterface)
        Self.advertisementAreaConstraintsInterface_AdvertisementArea_t = Self.advertisementAreaConstraintsInterface_AdvertisementArea_t
    End Method
    

    Method setCampaign(campaign:String)
        Self.campaign_AdvertisementArea = campaign
    End Method
End Type

Type AdvertisementArea_S
    Global jinst:AdvertisementArea_S

    Function jc:AdvertisementArea_S()
        If jinst = Null Then
            jinst = New AdvertisementArea_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

