' Generated Code Do Not Modify
' package org.allbinary.graphics.canvas.transition.progress
' juses ProgressRunnable LogUtil Activity ProgressCanvas AndroidBasicTitleProgressBar CommonStrings Exception

Type TitleProgressBarPortionSetProgressRunnable Extends ProgressRunnable
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_TitleProgressBarPortionSetProgressRunnable()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_TitleProgressBarPortionSetProgressRunnable:TitleProgressBarPortionSetProgressRunnable(midletActivity:Activity, progressCanvas_l:ProgressCanvas)
        Self.jinit_ProgressRunnable(midletActivity, progressCanvas_l)
        Self.jfields_TitleProgressBarPortionSetProgressRunnable()
        Return Self
    End Method
    

    Method run()
        Try
            Local progressCanvas_l:AndroidBasicTitleProgressBar = AndroidBasicTitleProgressBar(Self.progressCanvas_t)
            Self.midletActivity.onSetProgress(JR.d2i((Self.progressCanvas_t.getValue() + (Self.progressCanvas_t.getMaxValue() / Float(progressCanvas_l.getPortion())))), Self.progressCanvas_t.getText())
        Catch e:Exception
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            Self.logUtil_t.put(commonStrings_l.EXCEPTION, Self, commonStrings_l.RUN, e)
        End Try
    End Method
End Type

Type TitleProgressBarPortionSetProgressRunnable_S
    Global jinst:TitleProgressBarPortionSetProgressRunnable_S

    Function jc:TitleProgressBarPortionSetProgressRunnable_S()
        If jinst = Null Then
            jinst = New TitleProgressBarPortionSetProgressRunnable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

