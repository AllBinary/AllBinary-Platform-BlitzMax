' Generated Code Do Not Modify
' package org.allbinary.data.tables.advertisement.campaign.internal
' juses LogUtil AdvertisementCampaignInternalEntity AdvertisementCampaignInternalEntityInterface LogConfigTypes LogConfigTypeFactory CommonStrings Exception

Type AdvertisementCampaignInternalEntityFactory Extends JObject
    

    Method jinit_AdvertisementCampaignInternalEntityFactory:AdvertisementCampaignInternalEntityFactory()
        Return Self
    End Method
End Type

Type AdvertisementCampaignInternalEntityFactory_S
    Global jinst:AdvertisementCampaignInternalEntityFactory_S
    Field CLASSNAME:String

    Function jc:AdvertisementCampaignInternalEntityFactory_S()
        If jinst = Null Then
            jinst = New AdvertisementCampaignInternalEntityFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.CLASSNAME = "org.allbinary.data.tables.AdvertisementCampaignEntity"
    End Method
    

    Function getInstance:AdvertisementCampaignInternalEntityInterface()
        Local logUtil_l:LogUtil = LogUtil_S.getInstance()
        Try
            Return AdvertisementCampaignInternalEntityInterface(New AdvertisementCampaignInternalEntity.jinit_AdvertisementCampaignInternalEntity())
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().ENTITYFACTORYERROR) Then
                Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
                logUtil_l.put(commonStrings_l.EXCEPTION, "AdvertisementCampaignEntityFactory", commonStrings_l.GET_INSTANCE, e)
            End If
            Return Null
        End Try
        Return Null
    End Function
End Type

