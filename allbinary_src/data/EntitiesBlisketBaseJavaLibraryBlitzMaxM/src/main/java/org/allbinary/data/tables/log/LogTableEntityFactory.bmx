' Generated Code Do Not Modify
' package org.allbinary.data.tables.log
' juses LogUtil LogTableEntity LogConfigTypes LogConfigTypeFactory CommonStrings Exception

Type LogTableEntityFactory Extends JObject
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_LogTableEntityFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_LogTableEntityFactory:LogTableEntityFactory()
        Self.jfields_LogTableEntityFactory()
        Return Self
    End Method
    

    Method getLogTableEntityInstance:LogTableEntity()
        Try
            Return New LogTableEntity.jinit_LogTableEntity()
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().ENTITYFACTORYERROR) Then
                Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
                Self.logUtil_t.put(commonStrings_l.EXCEPTION, Self, commonStrings_l.GET_INSTANCE, e)
            End If
            Return Null
        End Try
        Return Null
    End Method
End Type

Type LogTableEntityFactory_S
    Global jinst:LogTableEntityFactory_S
    Field instance:LogTableEntityFactory

    Function jc:LogTableEntityFactory_S()
        If jinst = Null Then
            jinst = New LogTableEntityFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New LogTableEntityFactory.jinit_LogTableEntityFactory()
    End Method
    

    Function getInstance:LogTableEntityFactory()
        Return LogTableEntityFactory_S.jc().instance
    End Function
End Type

