' Generated Code Do Not Modify
' package org.allbinary.game.score
' juses HighScores CommonStrings

Type NullHighScoresSingletonFactory Extends JObject

    Method jinit_NullHighScoresSingletonFactory:NullHighScoresSingletonFactory()
        Return Self
    End Method
End Type

Type NullHighScoresSingletonFactory_S
    Global jinst:NullHighScoresSingletonFactory_S
    Field SINGLETON:HighScores

    Function jc:NullHighScoresSingletonFactory_S()
        If jinst = Null Then
            jinst = New NullHighScoresSingletonFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.SINGLETON = New HighScores.jinit_HighScores(CommonStrings_S.getInstance().LOADING, "High Scores Not Loaded", CommonStrings_S.getInstance().PERIODS)
    End Method
    

    Function getInstance:HighScores()
        Return NullHighScoresSingletonFactory_S.jc().SINGLETON
    End Function
End Type

