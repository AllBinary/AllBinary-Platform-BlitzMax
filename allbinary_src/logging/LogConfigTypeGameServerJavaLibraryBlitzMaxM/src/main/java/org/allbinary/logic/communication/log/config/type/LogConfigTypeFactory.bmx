' Generated Code Do Not Modify
' package org.allbinary.logic.communication.log.config.type
' juses LogConfigType LogConfigTypes

Type LogConfigTypeFactory Extends JObject
    Field NO_DESCRIPTION_LogConfigTypeFactory:String
    Field INIT_SERVER:LogConfigType
    Field LOBBY_SERVER:LogConfigType
    Field GAME_SERVER:LogConfigType
    Field GAME_SIMULATOR:LogConfigType
    Field CUSTOM_TYPES:LogConfigType

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_LogConfigTypeFactory()
        Self.NO_DESCRIPTION_LogConfigTypeFactory = "No Description"
        Self.INIT_SERVER = New LogConfigType.jinit_LogConfigType("Init Server", Self.NO_DESCRIPTION_LogConfigTypeFactory)
        Self.LOBBY_SERVER = New LogConfigType.jinit_LogConfigType("Lobby Server", Self.NO_DESCRIPTION_LogConfigTypeFactory)
        Self.GAME_SERVER = New LogConfigType.jinit_LogConfigType("Game Server", Self.NO_DESCRIPTION_LogConfigTypeFactory)
        Self.GAME_SIMULATOR = New LogConfigType.jinit_LogConfigType("Game Simulator", Self.NO_DESCRIPTION_LogConfigTypeFactory)
        Self.CUSTOM_TYPES = New LogConfigType.jinit_LogConfigType("Custom Types", Self.NO_DESCRIPTION_LogConfigTypeFactory)
    End Method
    

    Method jinit_LogConfigTypeFactory:LogConfigTypeFactory()
        Self.jfields_LogConfigTypeFactory()
        LogConfigTypes_S.jc().LOGGING.add(Self.INIT_SERVER)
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

