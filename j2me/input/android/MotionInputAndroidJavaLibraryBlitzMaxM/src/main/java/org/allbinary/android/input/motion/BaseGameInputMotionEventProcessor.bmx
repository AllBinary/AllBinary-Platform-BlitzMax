' Generated Code Do Not Modify
' package org.allbinary.android.input.motion
' juses MotionEventProcessor CommonStrings GameMotionGestureListener MotionGestureReceiveInterfaceFactory MotionEvent BasicMotionGesturesHandler

Type BaseGameInputMotionEventProcessor Extends MotionEventProcessor
    Field commonStrings_t:CommonStrings
    Field gameMotionGestureListener_BaseGameInputMotionEventProcessor_t:GameMotionGestureListener

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BaseGameInputMotionEventProcessor()
        Self.commonStrings_t = CommonStrings_S.getInstance()
    End Method
    

    Method jinit_BaseGameInputMotionEventProcessor:BaseGameInputMotionEventProcessor()
        Self.jinit_MotionEventProcessor()
        Self.jfields_BaseGameInputMotionEventProcessor()
        Self.gameMotionGestureListener_BaseGameInputMotionEventProcessor_t = New GameMotionGestureListener.jinit_GameMotionGestureListener(MotionGestureReceiveInterfaceFactory_S.getInstance())
        Self.addListener()
        Return Self
    End Method
    

    Method process(motionEvent_l:MotionEvent)
    End Method
    

    Method addListener()
        Local motionGesturesHandler:BasicMotionGesturesHandler = BasicMotionGesturesHandler_S.getInstance()
        motionGesturesHandler.addListenerInterface(Self.gameMotionGestureListener_BaseGameInputMotionEventProcessor_t)
    End Method
End Type

Type BaseGameInputMotionEventProcessor_S
    Global jinst:BaseGameInputMotionEventProcessor_S

    Function jc:BaseGameInputMotionEventProcessor_S()
        If jinst = Null Then
            jinst = New BaseGameInputMotionEventProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

