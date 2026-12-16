' Generated Code Do Not Modify
' package org.allbinary.logic.communication.log.config.type
' juses LogConfigType LogConfigTypes

Type LogConfigTypeFactory Extends JObject
    Field NO_DESCRIPTION_LogConfigTypeFactory:String
    Field OS:LogConfigType
    Field FACTORYERROR:LogConfigType
    Field FILE_t:LogConfigType
    Field FILEERROR:LogConfigType
    Field IDLOGGING:LogConfigType
    Field REPLACE:LogConfigType
    Field REPLACE_INFO:LogConfigType
    Field REPLACEERROR:LogConfigType

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_LogConfigTypeFactory()
        Self.NO_DESCRIPTION_LogConfigTypeFactory = "No Description"
        Self.OS = New LogConfigType.jinit_LogConfigType("Operating System", Self.NO_DESCRIPTION_LogConfigTypeFactory)
        Self.FACTORYERROR = New LogConfigType.jinit_LogConfigType("Factory Error", Self.NO_DESCRIPTION_LogConfigTypeFactory)
        Self.FILE_t = New LogConfigType.jinit_LogConfigType("File", Self.NO_DESCRIPTION_LogConfigTypeFactory)
        Self.FILEERROR = New LogConfigType.jinit_LogConfigType("File Error", Self.NO_DESCRIPTION_LogConfigTypeFactory)
        Self.IDLOGGING = New LogConfigType.jinit_LogConfigType("ID Logging", Self.NO_DESCRIPTION_LogConfigTypeFactory)
        Self.REPLACE = New LogConfigType.jinit_LogConfigType("Replace", Self.NO_DESCRIPTION_LogConfigTypeFactory)
        Self.REPLACE_INFO = New LogConfigType.jinit_LogConfigType("Replace Info", Self.NO_DESCRIPTION_LogConfigTypeFactory)
        Self.REPLACEERROR = New LogConfigType.jinit_LogConfigType("Replace Error", Self.NO_DESCRIPTION_LogConfigTypeFactory)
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

