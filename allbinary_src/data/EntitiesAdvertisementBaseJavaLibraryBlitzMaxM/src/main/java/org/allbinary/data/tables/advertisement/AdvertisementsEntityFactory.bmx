' Generated Code Do Not Modify
' package org.allbinary.data.tables.advertisement
' juses LogUtil AdvertisementsEntity AdvertisementsEntityInterface LogConfigTypes LogConfigTypeFactory CommonStrings Exception

Type AdvertisementsEntityFactory Extends JObject
    

    Method jinit_AdvertisementsEntityFactory:AdvertisementsEntityFactory()
        Return Self
    End Method
End Type

Type AdvertisementsEntityFactory_S
    Global jinst:AdvertisementsEntityFactory_S
    Field CLASSNAME:String

    Function jc:AdvertisementsEntityFactory_S()
        If jinst = Null Then
            jinst = New AdvertisementsEntityFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.CLASSNAME = "org.allbinary.data.tables.AdvertisementEntity"
    End Method
    

    Function getInstance:AdvertisementsEntityInterface()
        Local logUtil_l:LogUtil = LogUtil_S.getInstance()
        Try
            Return AdvertisementsEntityInterface(New AdvertisementsEntity.jinit_AdvertisementsEntity())
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().ENTITYFACTORYERROR) Then
                Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
                logUtil_l.put(commonStrings_l.EXCEPTION, "AdvertisementEntityFactory", commonStrings_l.GET_INSTANCE, e)
            End If
            Return Null
        End Try
        Return Null
    End Function
End Type

