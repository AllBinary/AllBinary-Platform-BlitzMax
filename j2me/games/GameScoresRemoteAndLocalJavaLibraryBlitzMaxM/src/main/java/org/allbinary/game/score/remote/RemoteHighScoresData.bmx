' Generated Code Do Not Modify
' package org.allbinary.game.score.remote
' juses

Type RemoteHighScoresData Extends JObject
    Field HIGH_SCORES:String
    Field CUSTOMER_USER_NAME:String
    Field DISPLAY_NAME:String
    Field SCORE:String
    Field GAME_INFO:String
    Field GAME_CONFIGURATION:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_RemoteHighScoresData()
        Self.HIGH_SCORES = "HIGH_SCORES"
        Self.CUSTOMER_USER_NAME = "CUSTOMER_USER_NAME"
        Self.DISPLAY_NAME = "DISPLAY_NAME"
        Self.SCORE = "SCORE"
        Self.GAME_INFO = "GAME_INFO"
        Self.GAME_CONFIGURATION = "GAME_CONFIGURATION"
    End Method

    Method jinit_RemoteHighScoresData:RemoteHighScoresData()
        Self.jfields_RemoteHighScoresData()
        Return Self
    End Method
End Type

Type RemoteHighScoresData_S
    Global jinst:RemoteHighScoresData_S
    Field SINGLETON:RemoteHighScoresData

    Function jc:RemoteHighScoresData_S()
        If jinst = Null Then
            jinst = New RemoteHighScoresData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.SINGLETON = New RemoteHighScoresData.jinit_RemoteHighScoresData()
    End Method
    

    Function getInstance:RemoteHighScoresData()
        Return RemoteHighScoresData_S.jc().SINGLETON
    End Function
End Type

