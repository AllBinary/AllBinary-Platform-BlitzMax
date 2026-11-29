' Generated Code Do Not Modify
' package org.allbinary.data.tables.advertisement.campaign.internal
' juses BasicDataTableInterface BasicArrayList HashMap

Interface AdvertisementCampaignInternalEntityInterface Extends BasicDataTableInterface
    Method delete_(value:String)
    Method insert(values:BasicArrayList)
    Method update(updatedValues:HashMap)
End Interface

Type AdvertisementCampaignInternalEntityInterface_S
    Global jinst:AdvertisementCampaignInternalEntityInterface_S

    Function jc:AdvertisementCampaignInternalEntityInterface_S()
        If jinst = Null Then
            jinst = New AdvertisementCampaignInternalEntityInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

