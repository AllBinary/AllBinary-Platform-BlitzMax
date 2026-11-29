' Generated Code Do Not Modify
' package org.allbinary.game.score
' juses HighScoresHelperBaseInterface LogUtil LastFetchHighScoresFactory HighScores CommonStrings StringMaker NullHighScoresSingletonFactory RuntimeException

Type HighScoresHelperBase Extends JObject Implements HighScoresHelperBaseInterface
    Field logUtil_t:LogUtil
    Field highScoresArrayP:HighScores[]

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_HighScoresHelperBase()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.highScoresArrayP = LastFetchHighScoresFactory_S.getInstance().highScoresArray
    End Method

    Method jinit_HighScoresHelperBase:HighScoresHelperBase()
        Self.jfields_HighScoresHelperBase()
        Return Self
    End Method
    

    Method setHighScoresArray(highScoresArrayP:HighScores[])
        If highScoresArrayP <> Null Then
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append(commonStrings_l.START).appendint(highScoresArrayP.Length).toString(), Self, "setHighScoresArray")
        Else
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            Self.logUtil_t.putF(commonStrings_l.START, Self, "setHighScoresArray")
        End If
        Self.highScoresArrayP = highScoresArrayP
    End Method
    

    Method getNextHighScores:HighScores()
        Return NullHighScoresSingletonFactory_S.getInstance()
    End Method
    

    Method isAnyHighScores:Int()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method setSelectedHighScores(selectedHighScores:HighScores)
    End Method
    

    Method getSelectedHighScores:HighScores()
        Return NullHighScoresSingletonFactory_S.getInstance()
    End Method
    

    Method getHighScoresArray:HighScores[]()
        Return Self.highScoresArrayP
    End Method
    

    Method selectHighScores()
    End Method
End Type

Type HighScoresHelperBase_S
    Global jinst:HighScoresHelperBase_S

    Function jc:HighScoresHelperBase_S()
        If jinst = Null Then
            jinst = New HighScoresHelperBase_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

