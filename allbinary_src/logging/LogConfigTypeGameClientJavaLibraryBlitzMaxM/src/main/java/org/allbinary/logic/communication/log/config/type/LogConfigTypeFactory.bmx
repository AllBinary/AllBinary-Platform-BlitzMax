' Generated Code Do Not Modify
' package org.allbinary.logic.communication.log.config.type
' juses LogConfigType LogConfigTypes

Type LogConfigTypeFactory Extends JObject
    Field NO_DESCRIPTION_LogConfigTypeFactory:String
    Field OS:LogConfigType
    Field FACTORYERROR:LogConfigType

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_LogConfigTypeFactory()
        Self.NO_DESCRIPTION_LogConfigTypeFactory = "No Description"
        Self.OS = New LogConfigType.jinit_LogConfigType("Operating System", Self.NO_DESCRIPTION_LogConfigTypeFactory)
        Self.FACTORYERROR = New LogConfigType.jinit_LogConfigType("Factory Error", Self.NO_DESCRIPTION_LogConfigTypeFactory)
    End Method
    

    Method jinit_LogConfigTypeFactory:LogConfigTypeFactory()
        Self.jfields_LogConfigTypeFactory()
        LogConfigTypes_S.jc().LOGGING.add(Self.OS)
        LogConfigTypes_S.jc().LOGGING.add(Self.FACTORYERROR)
        Return Self
    End Method
End Type

Type LogConfigTypeFactory_S
    Global jinst:LogConfigTypeFactory_S
    Field instance:LogConfigTypeFactory

    Function jc:LogConfigTypeFactory_S()
        If jinst = Null Then
            jinst = New LogConfigTypeFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New LogConfigTypeFactory.jinit_LogConfigTypeFactory()
    End Method
    

    Function getInstance:LogConfigTypeFactory()
        Return LogConfigTypeFactory_S.jc().instance
    End Function
End Type

