' Generated Code Do Not Modify
' package org.allbinary.data.tables.advertisement.sales
' juses LogUtil AffiliateSalesEntity AffiliateSalesEntityInterface LogConfigTypes LogConfigTypeFactory CommonStrings Exception

Type AffiliateSalesEntityFactory Extends JObject
    

    Method jinit_AffiliateSalesEntityFactory:AffiliateSalesEntityFactory()
        Return Self
    End Method
End Type

Type AffiliateSalesEntityFactory_S
    Global jinst:AffiliateSalesEntityFactory_S
    Field CLASSNAME:String

    Function jc:AffiliateSalesEntityFactory_S()
        If jinst = Null Then
            jinst = New AffiliateSalesEntityFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.CLASSNAME = "org.allbinary.data.tables.AffiliatesSalesEntity"
    End Method
    

    Function getInstance:AffiliateSalesEntityInterface()
        Local logUtil_l:LogUtil = LogUtil_S.getInstance()
        Try
            Return AffiliateSalesEntityInterface(New AffiliateSalesEntity.jinit_AffiliateSalesEntity())
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().ENTITYFACTORYERROR) Then
                Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
                logUtil_l.put(commonStrings_l.EXCEPTION, "AffiliateEntityFactory", commonStrings_l.GET_INSTANCE, e)
            End If
            Return Null
        End Try
        Return Null
    End Function
End Type

