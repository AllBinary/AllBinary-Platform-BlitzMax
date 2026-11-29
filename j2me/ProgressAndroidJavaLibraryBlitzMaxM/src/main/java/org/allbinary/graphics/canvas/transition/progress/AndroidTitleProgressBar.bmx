' Generated Code Do Not Modify
' package org.allbinary.graphics.canvas.transition.progress
' juses ProgressCanvas Runnable LogUtil CommonStrings Exception NullProgressActivity ProgressActivityInterface BasicColor Graphics

Type AndroidTitleProgressBar Extends ProgressCanvas
    Field showTitleProgressBarRunnable_AndroidTitleProgressBar_t:AndroidTitleProgressBar_ShowTitleProgressBarRunnable
    Field dismissTitleProgressBarRunnable_AndroidTitleProgressBar_t:AndroidTitleProgressBar_DismissTitleProgressBarRunnable
    Field progressDialogPortionSetProgressRunnable_AndroidTitleProgressBar:AndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable
    Field progressDialogSetProgressRunnable_AndroidTitleProgressBar:AndroidTitleProgressBar_TitleProgressBarSetProgressRunnable
    Field progressActivity_AndroidTitleProgressBar:ProgressActivityInterface
    Field portion_AndroidTitleProgressBar:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AndroidTitleProgressBar()
        Self.showTitleProgressBarRunnable_AndroidTitleProgressBar_t = New AndroidTitleProgressBar_ShowTitleProgressBarRunnable.jinit_AndroidTitleProgressBar_ShowTitleProgressBarRunnable(Self, Self)
        Self.dismissTitleProgressBarRunnable_AndroidTitleProgressBar_t = New AndroidTitleProgressBar_DismissTitleProgressBarRunnable.jinit_AndroidTitleProgressBar_DismissTitleProgressBarRunnable(Self, Self)
        Self.progressDialogPortionSetProgressRunnable_AndroidTitleProgressBar = New AndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable.jinit_AndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable(Self, Self)
        Self.progressDialogSetProgressRunnable_AndroidTitleProgressBar = New AndroidTitleProgressBar_TitleProgressBarSetProgressRunnable.jinit_AndroidTitleProgressBar_TitleProgressBarSetProgressRunnable(Self, Self)
        Self.progressActivity_AndroidTitleProgressBar = NullProgressActivity_S.jc().NULL_PROGRESS_ACTIVITY
        Self.portion_AndroidTitleProgressBar = 0
    End Method
    

    Method jinit_AndroidTitleProgressBar:AndroidTitleProgressBar(title:String, backgroundBasicColor:BasicColor, foregroundBasicColor:BasicColor)
        Self.jinit_ProgressCanvas(title, backgroundBasicColor, foregroundBasicColor)
        Self.jfields_AndroidTitleProgressBar()
        Return Self
    End Method
    

    Method init(activity:ProgressActivityInterface)
        Self.progressActivity_AndroidTitleProgressBar = activity
    End Method
    

    Method isInitialized:Int()
        If Self.progressActivity_AndroidTitleProgressBar <> NullProgressActivity_S.jc().NULL_PROGRESS_ACTIVITY Then
            Return True
        Else
            Return False
        End If
        Return False
    End Method
    

    Method start()
        Try
            Self.logUtil_t.putF(Self.commonStrings_t.START, Self, Self.commonStrings_t.START_METHOD_NAME)
            Super.start()
            Self.progressActivity_AndroidTitleProgressBar.runOnUiThread(Self.showTitleProgressBarRunnable_AndroidTitleProgressBar_t)
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, Self.commonStrings_t.START_METHOD_NAME, e)
        End Try
    End Method
    

    Method end_()
        Try
            Self.logUtil_t.putF(Self.commonStrings_t.START, Self, Self.commonStrings_t.END_METHOD_NAME)
            Self.progressActivity_AndroidTitleProgressBar.runOnUiThread(Self.dismissTitleProgressBarRunnable_AndroidTitleProgressBar_t)
            Super.end_()
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, Self.commonStrings_t.END_METHOD_NAME, e)
        End Try
    End Method
    

    Method addPortion(value:Int, text:String, index:Int)
        Try
            Super.addPortion(value, text, index)
            Self.portion_AndroidTitleProgressBar = value
            Self.progressActivity_AndroidTitleProgressBar.runOnUiThread(Self.progressDialogPortionSetProgressRunnable_AndroidTitleProgressBar)
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, Self.ADD_PORTION, e)
        End Try
    End Method
    

    Method addNormalPortion(value:Int, text:String)
        Try
            Super.addNormalPortion(value, text)
            Self.portion_AndroidTitleProgressBar = value
            Self.progressActivity_AndroidTitleProgressBar.runOnUiThread(Self.progressDialogPortionSetProgressRunnable_AndroidTitleProgressBar)
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, Self.ADD_PORTION, e)
        End Try
    End Method
    

    Method setValue(value:Int)
        Try
            Super.setValue(value)
            Self.progressActivity_AndroidTitleProgressBar.runOnUiThread(Self.progressDialogSetProgressRunnable_AndroidTitleProgressBar)
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "setValue", e)
        End Try
    End Method
    

    Method waitUntilDisplayed()
    End Method
    

    Method paint(graphics_l:Graphics)
    End Method
End Type

Type AndroidTitleProgressBar_S
    Global jinst:AndroidTitleProgressBar_S

    Function jc:AndroidTitleProgressBar_S()
        If jinst = Null Then
            jinst = New AndroidTitleProgressBar_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

Type AndroidTitleProgressBar_TitleProgressBarSetProgressRunnable Extends JObject Implements Runnable
    Field jouter_AndroidTitleProgressBar_TitleProgressBarSetProgressRunnable:AndroidTitleProgressBar
    Field androidTitleProgressBar_TitleProgressBarSetProgressRunnable_t:AndroidTitleProgressBar
        

        Method jinit_AndroidTitleProgressBar_TitleProgressBarSetProgressRunnable:AndroidTitleProgressBar_TitleProgressBarSetProgressRunnable(jouter:AndroidTitleProgressBar, androidTitleProgressBar_l:AndroidTitleProgressBar)
            Self.jouter_AndroidTitleProgressBar_TitleProgressBarSetProgressRunnable = jouter
            Self.androidTitleProgressBar_TitleProgressBarSetProgressRunnable_t = androidTitleProgressBar_l
            Return Self
        End Method
        

        Method run()
            Local logUtil_l:LogUtil = LogUtil_S.getInstance()
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            Try
                Local value:Int = JR.d2i(Self.androidTitleProgressBar_TitleProgressBarSetProgressRunnable_t.getValue())
                Self.androidTitleProgressBar_TitleProgressBarSetProgressRunnable_t.progressActivity_AndroidTitleProgressBar.onTitleProgressBarSetProgress(value)
            Catch e:Exception
                logUtil_l.put(commonStrings_l.EXCEPTION, Self, commonStrings_l.RUN, e)
            End Try
        End Method
End Type

Type AndroidTitleProgressBar_TitleProgressBarSetProgressRunnable_S
    Global jinst:AndroidTitleProgressBar_TitleProgressBarSetProgressRunnable_S

    Function jc:AndroidTitleProgressBar_TitleProgressBarSetProgressRunnable_S()
        If jinst = Null Then
            jinst = New AndroidTitleProgressBar_TitleProgressBarSetProgressRunnable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

Type AndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable Extends JObject Implements Runnable
    Field jouter_AndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable:AndroidTitleProgressBar
    Field androidTitleProgressBar_TitleProgressBarSetProgressRunnable_t:AndroidTitleProgressBar
        

        Method jinit_AndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable:AndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable(jouter:AndroidTitleProgressBar, androidTitleProgressBar_l:AndroidTitleProgressBar)
            Self.jouter_AndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable = jouter
            Self.androidTitleProgressBar_TitleProgressBarSetProgressRunnable_t = androidTitleProgressBar_l
            Return Self
        End Method
        

        Method run()
            Local logUtil_l:LogUtil = LogUtil_S.getInstance()
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            Try
                Local value:Int = Int((Self.androidTitleProgressBar_TitleProgressBarSetProgressRunnable_t.getValue() + (Self.androidTitleProgressBar_TitleProgressBarSetProgressRunnable_t.getMaxValue() / Self.androidTitleProgressBar_TitleProgressBarSetProgressRunnable_t.portion_AndroidTitleProgressBar)))
                Self.androidTitleProgressBar_TitleProgressBarSetProgressRunnable_t.progressActivity_AndroidTitleProgressBar.onTitleProgressBarSetProgress(value)
            Catch e:Exception
                logUtil_l.put(commonStrings_l.EXCEPTION, Self, commonStrings_l.RUN, e)
            End Try
        End Method
End Type

Type AndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable_S
    Global jinst:AndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable_S

    Function jc:AndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable_S()
        If jinst = Null Then
            jinst = New AndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

Type AndroidTitleProgressBar_ShowTitleProgressBarRunnable Extends JObject Implements Runnable
    Field jouter_AndroidTitleProgressBar_ShowTitleProgressBarRunnable:AndroidTitleProgressBar
    Field androidTitleProgressBar_TitleProgressBarSetProgressRunnable_t:AndroidTitleProgressBar
        

        Method jinit_AndroidTitleProgressBar_ShowTitleProgressBarRunnable:AndroidTitleProgressBar_ShowTitleProgressBarRunnable(jouter:AndroidTitleProgressBar, androidTitleProgressBar_l:AndroidTitleProgressBar)
            Self.jouter_AndroidTitleProgressBar_ShowTitleProgressBarRunnable = jouter
            Self.androidTitleProgressBar_TitleProgressBarSetProgressRunnable_t = androidTitleProgressBar_l
            Return Self
        End Method
        

        Method run()
            Local logUtil_l:LogUtil = LogUtil_S.getInstance()
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            Try
                Local maxValue:Int = JR.d2i(Self.androidTitleProgressBar_TitleProgressBarSetProgressRunnable_t.getMaxValue())
                Self.androidTitleProgressBar_TitleProgressBarSetProgressRunnable_t.progressActivity_AndroidTitleProgressBar.onShowTitleProgressBar(maxValue, False)
            Catch e:Exception
                logUtil_l.put(commonStrings_l.EXCEPTION, Self, commonStrings_l.RUN, e)
            End Try
        End Method
End Type

Type AndroidTitleProgressBar_ShowTitleProgressBarRunnable_S
    Global jinst:AndroidTitleProgressBar_ShowTitleProgressBarRunnable_S

    Function jc:AndroidTitleProgressBar_ShowTitleProgressBarRunnable_S()
        If jinst = Null Then
            jinst = New AndroidTitleProgressBar_ShowTitleProgressBarRunnable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

Type AndroidTitleProgressBar_DismissTitleProgressBarRunnable Extends JObject Implements Runnable
    Field jouter_AndroidTitleProgressBar_DismissTitleProgressBarRunnable:AndroidTitleProgressBar
    Field androidTitleProgressBar_TitleProgressBarSetProgressRunnable_t:AndroidTitleProgressBar
        

        Method jinit_AndroidTitleProgressBar_DismissTitleProgressBarRunnable:AndroidTitleProgressBar_DismissTitleProgressBarRunnable(jouter:AndroidTitleProgressBar, androidTitleProgressBar_l:AndroidTitleProgressBar)
            Self.jouter_AndroidTitleProgressBar_DismissTitleProgressBarRunnable = jouter
            Self.androidTitleProgressBar_TitleProgressBarSetProgressRunnable_t = androidTitleProgressBar_l
            Return Self
        End Method
        

        Method run()
            Local logUtil_l:LogUtil = LogUtil_S.getInstance()
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            Try
                Self.androidTitleProgressBar_TitleProgressBarSetProgressRunnable_t.progressActivity_AndroidTitleProgressBar.onDismissTitleProgressBar()
            Catch e:Exception
                logUtil_l.put(commonStrings_l.EXCEPTION, Self, commonStrings_l.RUN, e)
            End Try
        End Method
End Type

Type AndroidTitleProgressBar_DismissTitleProgressBarRunnable_S
    Global jinst:AndroidTitleProgressBar_DismissTitleProgressBarRunnable_S

    Function jc:AndroidTitleProgressBar_DismissTitleProgressBarRunnable_S()
        If jinst = Null Then
            jinst = New AndroidTitleProgressBar_DismissTitleProgressBarRunnable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

