' Generated Code Do Not Modify
' package org.allbinary.graphics.canvas.transition.progress
' juses ProgressRunnable LogUtil Activity ProgressCanvas CommonStrings Exception

Type TitleProgressBarSetProgressRunnable Extends ProgressRunnable
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_TitleProgressBarSetProgressRunnable()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_TitleProgressBarSetProgressRunnable:TitleProgressBarSetProgressRunnable(midletActivity:Activity, progressCanvas_l:ProgressCanvas)
        Self.jinit_ProgressRunnable(midletActivity, progressCanvas_l)
        Self.jfields_TitleProgressBarSetProgressRunnable()
        Return Self
    End Method
    

    Method run()
        Try
            Self.midletActivity.onSetProgress(JR.d2i(Self.progressCanvas_t.getValue()), Self.progressCanvas_t.getText())
        Catch e:Exception
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            Self.logUtil_t.put(commonStrings_l.EXCEPTION, Self, commonStrings_l.RUN, e)
        End Try
    End Method
End Type

Type TitleProgressBarSetProgressRunnable_S
    Global jinst:TitleProgressBarSetProgressRunnable_S

    Function jc:TitleProgressBarSetProgressRunnable_S()
        If jinst = Null Then
            jinst = New TitleProgressBarSetProgressRunnable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

