' Generated Code Do Not Modify
' package org.allbinary.data.tables.workflow
' juses LogUtil WorkFlowEntity CommonStrings LogConfigTypes LogConfigTypeFactory Exception

Type WorkFlowEntityFactory Extends JObject
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_WorkFlowEntityFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_WorkFlowEntityFactory:WorkFlowEntityFactory()
        Self.jfields_WorkFlowEntityFactory()
        Return Self
    End Method
    

    Method create2:WorkFlowEntity()
        Try
            Return New WorkFlowEntity.jinit_WorkFlowEntity()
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

Type WorkFlowEntityFactory_S
    Global jinst:WorkFlowEntityFactory_S
    Field instance:WorkFlowEntityFactory

    Function jc:WorkFlowEntityFactory_S()
        If jinst = Null Then
            jinst = New WorkFlowEntityFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New WorkFlowEntityFactory.jinit_WorkFlowEntityFactory()
    End Method
    

    Function getInstance:WorkFlowEntityFactory()
        Return WorkFlowEntityFactory_S.jc().instance
    End Function
End Type

