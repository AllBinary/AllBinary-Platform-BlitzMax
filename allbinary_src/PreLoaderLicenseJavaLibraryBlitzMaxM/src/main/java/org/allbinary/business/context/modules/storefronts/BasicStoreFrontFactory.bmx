' Generated Code Do Not Modify
' package org.allbinary.business.context.modules.storefronts
' juses LogUtil BasicStoreFrontsEntity LogConfigTypes LogConfigTypeFactory CommonStrings Exception BasicStoreFrontInterface

Type BasicStoreFrontFactory Extends JObject
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BasicStoreFrontFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_BasicStoreFrontFactory:BasicStoreFrontFactory()
        Self.jfields_BasicStoreFrontFactory()
        Return Self
    End Method
    

    Method getInstance:BasicStoreFrontInterface(storeName:String)
        Try
            Local storeFronts:BasicStoreFrontsEntity = New BasicStoreFrontsEntity.jinit_BasicStoreFrontsEntity()
            Return storeFronts.getStoreFrontInterface(storeName)
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().FACTORYERROR) Then
                Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
                Self.logUtil_t.put(commonStrings_l.EXCEPTION, Self, commonStrings_l.GET_INSTANCE, e)
            End If
            Return Null
        End Try
        Return Null
    End Method
End Type

Type BasicStoreFrontFactory_S
    Global jinst:BasicStoreFrontFactory_S
    Field instance:BasicStoreFrontFactory

    Function jc:BasicStoreFrontFactory_S()
        If jinst = Null Then
            jinst = New BasicStoreFrontFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New BasicStoreFrontFactory.jinit_BasicStoreFrontFactory()
    End Method
    

    Function getInstance:BasicStoreFrontFactory()
        Return BasicStoreFrontFactory_S.jc().instance
    End Function
End Type

