' Generated Code Do Not Modify
' package org.allbinary.data.tables.staticpages
' juses LogUtil StaticPagesEntity CommonStrings LogConfigTypes LogConfigTypeFactory Exception

Type StaticPagesEntityFactory Extends JObject
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_StaticPagesEntityFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_StaticPagesEntityFactory:StaticPagesEntityFactory()
        Self.jfields_StaticPagesEntityFactory()
        Return Self
    End Method
    

    Method getStaticPagesEntityInstance:StaticPagesEntity()
        Try
            Return New StaticPagesEntity.jinit_StaticPagesEntity()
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

Type StaticPagesEntityFactory_S
    Global jinst:StaticPagesEntityFactory_S
    Field instance:StaticPagesEntityFactory

    Function jc:StaticPagesEntityFactory_S()
        If jinst = Null Then
            jinst = New StaticPagesEntityFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New StaticPagesEntityFactory.jinit_StaticPagesEntityFactory()
    End Method
    

    Function getInstance:StaticPagesEntityFactory()
        Return StaticPagesEntityFactory_S.jc().instance
    End Function
End Type

