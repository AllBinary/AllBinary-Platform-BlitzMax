' Generated Code Do Not Modify
' package org.allbinary.data.tables.advertisement.areas
' juses LogUtil AdvertisementAreasEntity AdvertisementAreasEntityInterface LogConfigTypes LogConfigTypeFactory CommonStrings Exception

Type AdvertisementAreasEntityFactory Extends JObject
    

    Method jinit_AdvertisementAreasEntityFactory:AdvertisementAreasEntityFactory()
        Return Self
    End Method
End Type

Type AdvertisementAreasEntityFactory_S
    Global jinst:AdvertisementAreasEntityFactory_S
    Field CLASSNAME:String

    Function jc:AdvertisementAreasEntityFactory_S()
        If jinst = Null Then
            jinst = New AdvertisementAreasEntityFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.CLASSNAME = "org.allbinary.data.tables.AdvertisementEntity"
    End Method
    

    Function getInstance:AdvertisementAreasEntityInterface()
        Local logUtil_l:LogUtil = LogUtil_S.getInstance()
        Try
            Return AdvertisementAreasEntityInterface(New AdvertisementAreasEntity.jinit_AdvertisementAreasEntity())
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().ENTITYFACTORYERROR) Then
                Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
                logUtil_l.put(commonStrings_l.EXCEPTION, "AdvertisementAreasEntityFactory", commonStrings_l.GET_INSTANCE, e)
            End If
            Return Null
        End Try
        Return Null
    End Function
End Type

