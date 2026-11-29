' Generated Code Do Not Modify
' package org.allbinary.android.input.api3
' juses Runnable LogUtil Activity Context InputMethodManager ViewCompositeInterface ForcedLogUtil View CommonStrings Exception

Type ShowVirtualKeyboardRunnable Extends JObject Implements Runnable
    Field logUtil_t:LogUtil
    Field activity_ShowVirtualKeyboardRunnable_t:Activity

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ShowVirtualKeyboardRunnable()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_ShowVirtualKeyboardRunnable:ShowVirtualKeyboardRunnable(activity_l:Activity)
        Self.jfields_ShowVirtualKeyboardRunnable()
        Self.activity_ShowVirtualKeyboardRunnable_t = activity_l
        Return Self
    End Method
    

    Method run()
        Try
            Local inputMethodManager_l:InputMethodManager = InputMethodManager(Self.activity_ShowVirtualKeyboardRunnable_t.getSystemService(Context_S.jc().INPUT_METHOD_SERVICE))
            Local viewCompositeInterface_l:ViewCompositeInterface = ViewCompositeInterface(Self.activity_ShowVirtualKeyboardRunnable_t)
            If viewCompositeInterface_l = Null Then
                ForcedLogUtil_S.log("Activity Null", Self)
            End If
            Local view_l:View = viewCompositeInterface_l.getView()
            inputMethodManager_l.toggleSoftInputFromWindow(view_l.getWindowToken(), InputMethodManager_S.jc().SHOW_FORCED, 0)
        Catch e:Exception
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            Self.logUtil_t.put(commonStrings_l.EXCEPTION, Self, commonStrings_l.RUN, e)
        End Try
    End Method
End Type

Type ShowVirtualKeyboardRunnable_S
    Global jinst:ShowVirtualKeyboardRunnable_S

    Function jc:ShowVirtualKeyboardRunnable_S()
        If jinst = Null Then
            jinst = New ShowVirtualKeyboardRunnable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

