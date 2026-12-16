' Generated Code Do Not Modify
' package org.allbinary.game.score.displayable
' juses ARunnable HighScoresCanvas CommonStrings LogUtil J2MEUtil StringMaker ABSystemWrapper Exception

Type HighScoreRunnable Extends ARunnable
    Field highScoresCanvas_t:HighScoresCanvas
    

    Method jinit_HighScoreRunnable:HighScoreRunnable(highScoresCanvas_l:HighScoresCanvas)
        Self.jinit_ARunnable()
        Self.highScoresCanvas_t = highScoresCanvas_l
        Return Self
    End Method
    

    Method run()
        Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
        Local logUtil_l:LogUtil = LogUtil_S.getInstance()
        Local highScoresCanvas_l:HighScoresCanvas = Self.highScoresCanvas_t
        Try
            Local isHTML:Int = J2MEUtil_S.isHTML()
            If (Not isHTML) Then
                #jl1
                While (Not highScoresCanvas_l.hasPainted)
                Wend
                highScoresCanvas_l.hasPainted = False
            End If
            Local stringMaker_l:StringMaker = New StringMaker.jinit_StringMaker()
            Local systemWrapper:ABSystemWrapper = ABSystemWrapper_S.getInstance()
            Local currentTimeMillis:Long = systemWrapper.currentTimeMillis()
            logUtil_l.putF(stringMaker_l.append("HighScoresCanvas - Request repaint to be sure: ").appendlong(currentTimeMillis).toString(), Self, commonStrings_l.RUN)
            highScoresCanvas_l.repaintBehavior_t.onChangeRepaint(highScoresCanvas_l)
            If (Not isHTML) Then
                #jl2
                While (Not highScoresCanvas_l.hasPainted)
                Wend
            End If
            stringMaker_l.delete_(0, stringMaker_l.length())
            logUtil_l.putF(stringMaker_l.append("HighScoresCanvas - Now that the canvas has completed repaint go ahead and fetch the scores: ").appendlong(currentTimeMillis).toString(), Self, commonStrings_l.RUN)
            highScoresCanvas_l.executeUpdate()
        Catch e:Exception
            logUtil_l.put(commonStrings_l.EXCEPTION_t, Self, commonStrings_l.RUN, e)
        End Try
    End Method
End Type

Type HighScoreRunnable_S
    Global jinst:HighScoreRunnable_S

    Function jc:HighScoreRunnable_S()
        If jinst = Null Then
            jinst = New HighScoreRunnable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

