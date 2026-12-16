' Generated Code Do Not Modify
' package org.allbinary.input.motion.gesture.observer
' juses CompleteMotionGestureListenerInterface LogUtil CommonStrings BasicArrayList Exception

Type NullCompleteMotionGestureReceiver Extends JObject Implements CompleteMotionGestureListenerInterface
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_NullCompleteMotionGestureReceiver()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_NullCompleteMotionGestureReceiver:NullCompleteMotionGestureReceiver()
        Self.jfields_NullCompleteMotionGestureReceiver()
        Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
        Self.logUtil_t.putF("Null Gesture Reciever", Self, commonStrings_l.CONSTRUCTOR_t)
        Return Self
    End Method
    

    Method onMotionGestureCompleted(list:BasicArrayList)
    End Method
End Type

Type NullCompleteMotionGestureReceiver_S
    Global jinst:NullCompleteMotionGestureReceiver_S

    Function jc:NullCompleteMotionGestureReceiver_S()
        If jinst = Null Then
            jinst = New NullCompleteMotionGestureReceiver_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

