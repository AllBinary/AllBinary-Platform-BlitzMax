' Generated Code Do Not Modify
' package org.allbinary.business.context.modules.storefront
' juses LogUtil StoreFrontsEntityFactory StoreFrontsEntity StoreFrontView DomNodeInterface CommonStrings LogConfigTypes LogConfigTypeFactory Exception

Type StoreFrontViewFactory Extends JObject
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_StoreFrontViewFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_StoreFrontViewFactory:StoreFrontViewFactory()
        Self.jfields_StoreFrontViewFactory()
        Return Self
    End Method
End Type

Type StoreFrontViewFactory_S
    Global jinst:StoreFrontViewFactory_S

    Function jc:StoreFrontViewFactory_S()
        If jinst = Null Then
            jinst = New StoreFrontViewFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function getInstance:DomNodeInterface(storeName:String)
        Local logUtil_l:LogUtil = LogUtil_S.getInstance()
        Try
            Local storeFronts:StoreFrontsEntity = StoreFrontsEntityFactory_S.getInstance().getStoreFrontsEntityInstance()
            Return DomNodeInterface(New StoreFrontView.jinit_StoreFrontView(storeFronts.getStoreFrontInterface(storeName)))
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

