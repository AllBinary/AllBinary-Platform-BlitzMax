' Generated Code Do Not Modify
' package org.allbinary.game.score
' juses HighScoresBase LogUtil HighScores GameInfo HighScoresResultsListener HighScoresHelperBase HighScoresHelperBaseInterface

Type NoHighScoresFactory Extends HighScoresBase
    Field logUtil_t:LogUtil
    Field NO_HIGH_SCORES:HighScores[]

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_NoHighScoresFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.NO_HIGH_SCORES = New HighScores[0]
    End Method
    

    Method jinit_NoHighScoresFactory:NoHighScoresFactory()
        Self.jinit_HighScoresBase()
        Self.jfields_NoHighScoresFactory()
        Return Self
    End Method
    

    Method fetchHighScores(gameInfo_l:GameInfo, highScoresResultsListener_l:HighScoresResultsListener)
        Self.logUtil_t.putF("Getting No HighScores", Self, "fetchHighScores")
        highScoresResultsListener_l.setHighScoresArray(Self.NO_HIGH_SCORES)
    End Method
    

    Method createHighScoresHelper:HighScoresHelperBaseInterface()
        Return New HighScoresHelperBase.jinit_HighScoresHelperBase()
    End Method
End Type

Type NoHighScoresFactory_S
    Global jinst:NoHighScoresFactory_S
    Field instance:NoHighScoresFactory

    Function jc:NoHighScoresFactory_S()
        If jinst = Null Then
            jinst = New NoHighScoresFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New NoHighScoresFactory.jinit_NoHighScoresFactory()
    End Method
    

    Function getInstance:NoHighScoresFactory()
        Return NoHighScoresFactory_S.jc().instance
    End Function
End Type

