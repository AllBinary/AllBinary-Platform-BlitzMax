' Generated Code Do Not Modify
' package org.allbinary.game.configuration.persistance
' juses KeyValuePersistance GamePersistanceStrings

Type GameConfigurationPersistanceSingleton Extends KeyValuePersistance
    

    Method jinit_GameConfigurationPersistanceSingleton:GameConfigurationPersistanceSingleton()
        Self.jinit_KeyValuePersistance(GamePersistanceStrings_S.getInstance().SAVED_GAME_CONFIGURATION_RECORD_ID)
        Return Self
    End Method
End Type

Type GameConfigurationPersistanceSingleton_S
    Global jinst:GameConfigurationPersistanceSingleton_S
    Field GAME_PERSISTANCE:GameConfigurationPersistanceSingleton

    Function jc:GameConfigurationPersistanceSingleton_S()
        If jinst = Null Then
            jinst = New GameConfigurationPersistanceSingleton_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.GAME_PERSISTANCE = New GameConfigurationPersistanceSingleton.jinit_GameConfigurationPersistanceSingleton()
    End Method
    

    Function getInstance:GameConfigurationPersistanceSingleton()
        Return GameConfigurationPersistanceSingleton_S.jc().GAME_PERSISTANCE
    End Function
End Type

