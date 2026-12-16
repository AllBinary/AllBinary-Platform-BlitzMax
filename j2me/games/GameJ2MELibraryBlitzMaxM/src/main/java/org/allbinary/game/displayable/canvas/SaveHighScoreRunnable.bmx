' Generated Code Do Not Modify
' package org.allbinary.game.displayable.canvas
' juses Runnable ProgressCanvasFactory ProgressCanvas HighScoreTextBox LogUtil CommonStrings Exception

Type SaveHighScoreRunnable Extends JObject Implements Runnable
    Field progressCanvas_SaveHighScoreRunnable_t:ProgressCanvas
    Field isLast_SaveHighScoreRunnable:Int
    Field textBox_SaveHighScoreRunnable:HighScoreTextBox

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_SaveHighScoreRunnable()
        Self.progressCanvas_SaveHighScoreRunnable_t = ProgressCanvasFactory_S.getInstance()
    End Method
    

    Method jinit_SaveHighScoreRunnable:SaveHighScoreRunnable(isLast:Int, textBox:HighScoreTextBox)
        Self.jfields_SaveHighScoreRunnable()
        Self.isLast_SaveHighScoreRunnable = isLast
        Self.textBox_SaveHighScoreRunnable = textBox
        Return Self
    End Method
    

    Method run()
        Local logUtil_l:LogUtil = LogUtil_S.getInstance()
        Try
            If Self.isLast_SaveHighScoreRunnable Then
                Self.textBox_SaveHighScoreRunnable.submit()
            Else
                Self.textBox_SaveHighScoreRunnable.saveHighScore()
            End If
        Catch e:Exception
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            logUtil_l.put(commonStrings_l.EXCEPTION_t, Self, "run", e)
            Self.progressCanvas_SaveHighScoreRunnable_t.end_()
        End Try
    End Method
End Type

Type SaveHighScoreRunnable_S
    Global jinst:SaveHighScoreRunnable_S

    Function jc:SaveHighScoreRunnable_S()
        If jinst = Null Then
            jinst = New SaveHighScoreRunnable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

