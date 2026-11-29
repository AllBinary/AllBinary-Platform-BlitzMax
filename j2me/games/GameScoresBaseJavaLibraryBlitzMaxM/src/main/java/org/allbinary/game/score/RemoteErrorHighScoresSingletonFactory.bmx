' Generated Code Do Not Modify
' package org.allbinary.game.score
' juses HighScores CommonStrings

Type RemoteErrorHighScoresSingletonFactory Extends JObject

    Method jinit_RemoteErrorHighScoresSingletonFactory:RemoteErrorHighScoresSingletonFactory()
        Return Self
    End Method
End Type

Type RemoteErrorHighScoresSingletonFactory_S
    Global jinst:RemoteErrorHighScoresSingletonFactory_S
    Field SINGLETON:HighScores

    Function jc:RemoteErrorHighScoresSingletonFactory_S()
        If jinst = Null Then
            jinst = New RemoteErrorHighScoresSingletonFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.SINGLETON = New HighScores.jinit_HighScores(CommonStrings_S.getInstance().LOADING, "Remote High Scores Did Not Load", CommonStrings_S.getInstance().PERIODS)
    End Method
    

    Function getInstance:HighScores()
        Return RemoteErrorHighScoresSingletonFactory_S.jc().SINGLETON
    End Function
End Type

