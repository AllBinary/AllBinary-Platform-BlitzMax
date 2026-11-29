' Generated Code Do Not Modify
' package org.allbinary.android.input.api3
' juses VirtualKeyboard VirtualKeyboardEventListenerInterface JInteger Activity Runnable ShowVirtualKeyboardRunnable HideVirtualKeyboardRunnable VirtualKeyboardEventHandler ForcedLogUtil EventStrings AllBinaryEventObject JBoolean VirtualKeyboardEvent

Type VirtualKeyboardAPI3 Extends VirtualKeyboard Implements VirtualKeyboardEventListenerInterface
    Field virtualKeyboard_VirtualKeyboardAPI3:Int
    Field activity_VirtualKeyboardAPI3_t:Activity
    Field showVirtualKeyboardRunnable_VirtualKeyboardAPI3:Runnable
    Field hideVirtualKeyboardRunnable_VirtualKeyboardAPI3:Runnable
    

    Method jinit_VirtualKeyboardAPI3:VirtualKeyboardAPI3(activity_l:Activity)
        Self.jinit_VirtualKeyboard()
        Self.activity_VirtualKeyboardAPI3_t = activity_l
        Self.showVirtualKeyboardRunnable_VirtualKeyboardAPI3 = New ShowVirtualKeyboardRunnable.jinit_ShowVirtualKeyboardRunnable(Self.activity_VirtualKeyboardAPI3_t)
        Self.hideVirtualKeyboardRunnable_VirtualKeyboardAPI3 = New HideVirtualKeyboardRunnable.jinit_HideVirtualKeyboardRunnable(Self.activity_VirtualKeyboardAPI3_t)
        Local virtualKeyboardEventHandler_l:VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_S.getInstance()
        virtualKeyboardEventHandler_l.removeAllListeners()
        virtualKeyboardEventHandler_l.addListenerInterface(Self)
        Return Self
    End Method
    

    Method onEvent(eventObject:AllBinaryEventObject)
        ForcedLogUtil_S.log(EventStrings_S.getInstance().PERFORMANCE_MESSAGE, Self)
    End Method
    

    Method onVirtualKeyboardEvent(virtualKeyboardEvent_l:VirtualKeyboardEvent)
        Local isShow:JBoolean = JBoolean(virtualKeyboardEvent_l.getSource())
        If isShow.booleanValue() Then
            Self.showVirtualKeyboard()
        Else
            Self.hideVirtualKeyboard()
        End If
    End Method
    

    Method forceHide()
        Self.hideVirtualKeyboard()
    End Method
    

    Method hide()
        If Self.virtualKeyboard_VirtualKeyboardAPI3 Then
            Self.forceHide()
        End If
    End Method
    

    Method showVirtualKeyboard()
        Self.activity_VirtualKeyboardAPI3_t.runOnUiThread(Self.showVirtualKeyboardRunnable_VirtualKeyboardAPI3)
        Self.virtualKeyboard_VirtualKeyboardAPI3 = True
    End Method
    

    Method hideVirtualKeyboard()
        Self.activity_VirtualKeyboardAPI3_t.runOnUiThread(Self.hideVirtualKeyboardRunnable_VirtualKeyboardAPI3)
        Self.virtualKeyboard_VirtualKeyboardAPI3 = False
    End Method
End Type

Type VirtualKeyboardAPI3_S
    Global jinst:VirtualKeyboardAPI3_S
    Field MAX_API:Int
    Field MIN_API:Int

    Function jc:VirtualKeyboardAPI3_S()
        If jinst = Null Then
            jinst = New VirtualKeyboardAPI3_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.MAX_API = JInteger_S.jc().MAX_VALUE
        Self.MIN_API = 3
    End Method
End Type

