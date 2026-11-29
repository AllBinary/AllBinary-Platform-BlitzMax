' Generated Code Do Not Modify
' package org.allbinary.graphics.canvas.transition.progress
' juses ProgressRunnable LogUtil Activity ProgressCanvas TransistionTypes CommonStrings Exception

Type DismissTitleProgressBarRunnable Extends ProgressRunnable
    Field logUtil_t:LogUtil
    Field ZOOM_OUT_AND_IN_DismissTitleProgressBarRunnable:Int[]

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_DismissTitleProgressBarRunnable()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.ZOOM_OUT_AND_IN_DismissTitleProgressBarRunnable = [Int(TransistionTypes_S.getInstance().ZOOM_OUT), Int(TransistionTypes_S.getInstance().ZOOM_IN)]
    End Method
    

    Method jinit_DismissTitleProgressBarRunnable:DismissTitleProgressBarRunnable(midletActivity:Activity, progressCanvas_l:ProgressCanvas)
        Self.jinit_ProgressRunnable(midletActivity, progressCanvas_l)
        Self.jfields_DismissTitleProgressBarRunnable()
        Return Self
    End Method
    

    Method run()
        Try
            Self.midletActivity.onDismissProgress(Self.ZOOM_OUT_AND_IN_DismissTitleProgressBarRunnable)
        Catch e:Exception
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            Self.logUtil_t.put(commonStrings_l.EXCEPTION, Self, commonStrings_l.RUN, e)
        End Try
    End Method
End Type

Type DismissTitleProgressBarRunnable_S
    Global jinst:DismissTitleProgressBarRunnable_S

    Function jc:DismissTitleProgressBarRunnable_S()
        If jinst = Null Then
            jinst = New DismissTitleProgressBarRunnable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

