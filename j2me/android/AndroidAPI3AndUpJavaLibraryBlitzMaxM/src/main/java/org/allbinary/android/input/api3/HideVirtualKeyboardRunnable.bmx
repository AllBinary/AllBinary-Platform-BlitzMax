' Generated Code Do Not Modify
' package org.allbinary.android.input.api3
' juses Runnable LogUtil Activity CommonStrings Context InputMethodManager ViewCompositeInterface ForcedLogUtil View IBinder Exception

Type HideVirtualKeyboardRunnable Extends JObject Implements Runnable
    Field logUtil_t:LogUtil
    Field activity_HideVirtualKeyboardRunnable_t:Activity

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_HideVirtualKeyboardRunnable()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_HideVirtualKeyboardRunnable:HideVirtualKeyboardRunnable(activity_l:Activity)
        Self.jfields_HideVirtualKeyboardRunnable()
        Self.activity_HideVirtualKeyboardRunnable_t = activity_l
        Return Self
    End Method
    

    Method run()
        Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
        Try
            Local inputMethodManager_l:InputMethodManager = InputMethodManager(Self.activity_HideVirtualKeyboardRunnable_t.getSystemService(Context_S.jc().INPUT_METHOD_SERVICE))
            Local viewCompositeInterface_l:ViewCompositeInterface = ViewCompositeInterface(Self.activity_HideVirtualKeyboardRunnable_t)
            If viewCompositeInterface_l = Null Then
                ForcedLogUtil_S.log("Activity Null", Self)
            End If
            Local view_l:View = viewCompositeInterface_l.getView()
            If view_l.getWindowToken() = Null Then
                Self.logUtil_t.putF("Unable to hide virtual keyboard as window token is null - This usually happens during loading when the view is not attached to a window", Self, commonStrings_l.RUN)
                Return
            End If
            Local token:IBinder = view_l.getWindowToken()
            inputMethodManager_l.hideSoftInputFromWindow(token, 0)
        Catch e:Exception
            Self.logUtil_t.put(commonStrings_l.EXCEPTION, Self, commonStrings_l.RUN, e)
        End Try
    End Method
End Type

Type HideVirtualKeyboardRunnable_S
    Global jinst:HideVirtualKeyboardRunnable_S

    Function jc:HideVirtualKeyboardRunnable_S()
        If jinst = Null Then
            jinst = New HideVirtualKeyboardRunnable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

