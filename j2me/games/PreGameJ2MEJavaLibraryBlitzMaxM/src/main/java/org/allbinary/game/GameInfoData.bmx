' Generated Code Do Not Modify
' package org.allbinary.game
' juses

Type GameInfoData Extends JObject
    Field GAME_TYPE:String
    Field GAME_MODE:String
    Field PLAYER_TYPE:String
    Field HIGHEST_LEVEL:String
    Field CURRENT_LEVEL:String
    Field SOFTWARE_INFORMATION:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GameInfoData()
        Self.GAME_TYPE = "GAME_TYPE"
        Self.GAME_MODE = "GAME_MODE"
        Self.PLAYER_TYPE = "PLAYER_TYPE"
        Self.HIGHEST_LEVEL = "HIGHEST_LEVEL"
        Self.CURRENT_LEVEL = "CURRENT_LEVEL"
        Self.SOFTWARE_INFORMATION = "SOFTWARE_INFORMATION"
    End Method
    

    Method jinit_GameInfoData:GameInfoData()
        Self.jfields_GameInfoData()
        Return Self
    End Method
End Type

Type GameInfoData_S
    Global jinst:GameInfoData_S
    Field instance:GameInfoData

    Function jc:GameInfoData_S()
        If jinst = Null Then
            jinst = New GameInfoData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New GameInfoData.jinit_GameInfoData()
    End Method
    

    Function getInstance:GameInfoData()
        Return GameInfoData_S.jc().instance
    End Function
End Type

