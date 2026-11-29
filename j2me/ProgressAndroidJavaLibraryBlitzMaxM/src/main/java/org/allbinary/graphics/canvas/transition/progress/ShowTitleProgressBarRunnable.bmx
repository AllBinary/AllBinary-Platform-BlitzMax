' Generated Code Do Not Modify
' package org.allbinary.graphics.canvas.transition.progress
' juses ProgressRunnable LogUtil Activity ProgressCanvas TransistionTypes CommonStrings Exception

Type ShowTitleProgressBarRunnable Extends ProgressRunnable
    Field logUtil_t:LogUtil
    Field FADE_IN_HALF_ShowTitleProgressBarRunnable:Int[]

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ShowTitleProgressBarRunnable()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.FADE_IN_HALF_ShowTitleProgressBarRunnable = [Int(TransistionTypes_S.getInstance().FADE_IN_TO_HALF_ALPHA), Int(TransistionTypes_S.getInstance().FADE_IN_FROM_HALF_ALPHA)]
    End Method
    

    Method jinit_ShowTitleProgressBarRunnable:ShowTitleProgressBarRunnable(midletActivity:Activity, progressCanvas_l:ProgressCanvas)
        Self.jinit_ProgressRunnable(midletActivity, progressCanvas_l)
        Self.jfields_ShowTitleProgressBarRunnable()
        Return Self
    End Method
    

    Method run()
        Try
            Self.midletActivity.onShowProgress(False, Self.FADE_IN_HALF_ShowTitleProgressBarRunnable)
        Catch e:Exception
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            Self.logUtil_t.put(commonStrings_l.EXCEPTION, Self, commonStrings_l.RUN, e)
        End Try
    End Method
End Type

Type ShowTitleProgressBarRunnable_S
    Global jinst:ShowTitleProgressBarRunnable_S

    Function jc:ShowTitleProgressBarRunnable_S()
        If jinst = Null Then
            jinst = New ShowTitleProgressBarRunnable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

