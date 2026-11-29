' Generated Code Do Not Modify
' package org.allbinary.game.configuration.persistance
' juses

Type GamePersistanceStrings Extends JObject
    Field SAVED_GAME_RECORD_ID:String
    Field SAVED_GAME_CONFIGURATION_RECORD_ID:String
    Field DEFAULT_INPUT_MAPPING_RECORD_ID:String
    Field SAVED_INPUT_CONFIGURATION_RECORD_ID:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GamePersistanceStrings()
        Self.SAVED_GAME_RECORD_ID = "_SG"
        Self.SAVED_GAME_CONFIGURATION_RECORD_ID = "_SGC"
        Self.DEFAULT_INPUT_MAPPING_RECORD_ID = "_DIM"
        Self.SAVED_INPUT_CONFIGURATION_RECORD_ID = "_SIC"
    End Method

    Method jinit_GamePersistanceStrings:GamePersistanceStrings()
        Self.jfields_GamePersistanceStrings()
        Return Self
    End Method
End Type

Type GamePersistanceStrings_S
    Global jinst:GamePersistanceStrings_S
    Field instance:GamePersistanceStrings

    Function jc:GamePersistanceStrings_S()
        If jinst = Null Then
            jinst = New GamePersistanceStrings_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New GamePersistanceStrings.jinit_GamePersistanceStrings()
    End Method
    

    Function getInstance:GamePersistanceStrings()
        Return GamePersistanceStrings_S.jc().instance
    End Function
End Type

