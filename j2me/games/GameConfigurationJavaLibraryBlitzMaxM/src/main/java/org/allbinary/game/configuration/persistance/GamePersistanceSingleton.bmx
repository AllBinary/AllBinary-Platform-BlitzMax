' Generated Code Do Not Modify
' package org.allbinary.game.configuration.persistance
' juses KeyValuePersistance GamePersistanceStrings

Type GamePersistanceSingleton Extends KeyValuePersistance
    

    Method jinit_GamePersistanceSingleton:GamePersistanceSingleton()
        Self.jinit_KeyValuePersistance(GamePersistanceStrings_S.getInstance().SAVED_GAME_RECORD_ID)
        Return Self
    End Method
End Type

Type GamePersistanceSingleton_S
    Global jinst:GamePersistanceSingleton_S
    Field GAME_PERSISTANCE:GamePersistanceSingleton

    Function jc:GamePersistanceSingleton_S()
        If jinst = Null Then
            jinst = New GamePersistanceSingleton_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.GAME_PERSISTANCE = New GamePersistanceSingleton.jinit_GamePersistanceSingleton()
    End Method
    

    Function getInstance:GamePersistanceSingleton()
        Return GamePersistanceSingleton_S.jc().GAME_PERSISTANCE
    End Function
End Type

