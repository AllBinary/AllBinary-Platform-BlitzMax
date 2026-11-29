' Generated Code Do Not Modify
' package org.allbinary.business.context.modules.storefront
' juses LogUtil StoreFrontsEntityFactory StoreFrontsEntity CommonStrings LogConfigTypes LogConfigTypeFactory Exception StoreFront

Type StoreFrontFactory Extends JObject
    

    Method jinit_StoreFrontFactory:StoreFrontFactory()
        Return Self
    End Method
End Type

Type StoreFrontFactory_S
    Global jinst:StoreFrontFactory_S

    Function jc:StoreFrontFactory_S()
        If jinst = Null Then
            jinst = New StoreFrontFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function getInstance:StoreFront(storeName:String)
        Local logUtil_l:LogUtil = LogUtil_S.getInstance()
        Try
            Local storeFronts:StoreFrontsEntity = StoreFrontsEntityFactory_S.getInstance().getStoreFrontsEntityInstance()
            Return storeFronts.getStoreFrontInterface(storeName)
        Catch e:Exception
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().FACTORYERROR) Then
                logUtil_l.put(commonStrings_l.EXCEPTION, "StoreFrontFactory", commonStrings_l.GET_INSTANCE, e)
            End If
            Return Null
        End Try
        Return Null
    End Function
End Type

