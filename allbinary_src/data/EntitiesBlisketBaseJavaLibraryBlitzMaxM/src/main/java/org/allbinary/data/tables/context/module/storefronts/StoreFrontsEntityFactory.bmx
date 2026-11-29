' Generated Code Do Not Modify
' package org.allbinary.data.tables.context.module.storefronts
' juses LogUtil StoreFrontsEntity CommonStrings LogConfigTypes LogConfigTypeFactory Exception

Type StoreFrontsEntityFactory Extends JObject
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_StoreFrontsEntityFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_StoreFrontsEntityFactory:StoreFrontsEntityFactory()
        Self.jfields_StoreFrontsEntityFactory()
        Return Self
    End Method
    

    Method getStoreFrontsEntityInstance:StoreFrontsEntity()
        Try
            Return New StoreFrontsEntity.jinit_StoreFrontsEntity()
        Catch e:Exception
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().ENTITYFACTORYERROR) Then
                Self.logUtil_t.put(commonStrings_l.EXCEPTION, Self, commonStrings_l.GET_INSTANCE, e)
            End If
            Return Null
        End Try
        Return Null
    End Method
End Type

Type StoreFrontsEntityFactory_S
    Global jinst:StoreFrontsEntityFactory_S
    Field instance:StoreFrontsEntityFactory

    Function jc:StoreFrontsEntityFactory_S()
        If jinst = Null Then
            jinst = New StoreFrontsEntityFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New StoreFrontsEntityFactory.jinit_StoreFrontsEntityFactory()
    End Method
    

    Function getInstance:StoreFrontsEntityFactory()
        Return StoreFrontsEntityFactory_S.jc().instance
    End Function
End Type

