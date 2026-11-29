' Generated Code Do Not Modify
' package org.allbinary.game.score
' juses NullUtil NoHighScoresFactory HighScores

Type LastFetchHighScoresFactory Extends JObject
    Field highScoresArray:HighScores[]

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_LastFetchHighScoresFactory()
        Self.highScoresArray = NoHighScoresFactory_S.getInstance().NO_HIGH_SCORES
    End Method

    Method jinit_LastFetchHighScoresFactory:LastFetchHighScoresFactory()
        Self.jfields_LastFetchHighScoresFactory()
        Return Self
    End Method
End Type

Type LastFetchHighScoresFactory_S
    Global jinst:LastFetchHighScoresFactory_S
    Field instance:Object

    Function jc:LastFetchHighScoresFactory_S()
        If jinst = Null Then
            jinst = New LastFetchHighScoresFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = NullUtil_S.getInstance().NULL_OBJECT
    End Method
    

    Function getInstance:LastFetchHighScoresFactory()
        If LastFetchHighScoresFactory_S.jc().instance = NullUtil_S.getInstance().NULL_OBJECT Then
            LastFetchHighScoresFactory_S.jc().instance = New LastFetchHighScoresFactory.jinit_LastFetchHighScoresFactory()
        End If
        Return LastFetchHighScoresFactory(LastFetchHighScoresFactory_S.jc().instance)
    End Function
End Type

