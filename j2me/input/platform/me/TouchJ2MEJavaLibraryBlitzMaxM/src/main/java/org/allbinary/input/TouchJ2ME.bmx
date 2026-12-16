' Generated Code Do Not Modify
' package org.allbinary.input
' juses LogUtil AllMotionRecognizer BasicMotionGesturesHandler GameMotionGestureListener MotionGestureReceiveInterfaceFactory CommonStrings Exception

Type TouchJ2ME Extends JObject
    Field logUtil_t:LogUtil
    Field DEVICE_ID_TouchJ2ME:Int
    Field motionRecognizer_TouchJ2ME:AllMotionRecognizer

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_TouchJ2ME()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.DEVICE_ID_TouchJ2ME = 0
        Self.motionRecognizer_TouchJ2ME = New AllMotionRecognizer.jinit_AllMotionRecognizer()
    End Method
    

    Method jinit_TouchJ2ME:TouchJ2ME()
        Self.jfields_TouchJ2ME()
        Local motionGesturesHandler:BasicMotionGesturesHandler = BasicMotionGesturesHandler(Self.motionRecognizer_TouchJ2ME.getMotionGestureRecognizer().getMotionGesturesHandler())
        motionGesturesHandler.addListenerInterface(New GameMotionGestureListener.jinit_GameMotionGestureListener(MotionGestureReceiveInterfaceFactory_S.getInstance()))
        Return Self
    End Method
    

    Method pointerDragged(x:Int, y:Int)
        Try
            Self.motionRecognizer_TouchJ2ME.processDraggedMotionEvent(x, y, Self.DEVICE_ID_TouchJ2ME, 0)
        Catch e:Exception
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            Self.logUtil_t.put(commonStrings_l.EXCEPTION_t, Self, "pointerDragged", e)
        End Try
    End Method
    

    Method pointerPressed(x:Int, y:Int)
        Try
            Self.motionRecognizer_TouchJ2ME.processStartMotionEvent(x, y, Self.DEVICE_ID_TouchJ2ME, 0)
        Catch e:Exception
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            Self.logUtil_t.put(commonStrings_l.EXCEPTION_t, Self, "pointerPressed", e)
        End Try
    End Method
    

    Method pointerReleased(x:Int, y:Int)
        Try
            Self.motionRecognizer_TouchJ2ME.processEndMotionEvent(x, y, Self.DEVICE_ID_TouchJ2ME, 0)
        Catch e:Exception
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            Self.logUtil_t.put(commonStrings_l.EXCEPTION_t, Self, "pointerReleased", e)
        End Try
    End Method
End Type

Type TouchJ2ME_S
    Global jinst:TouchJ2ME_S

    Function jc:TouchJ2ME_S()
        If jinst = Null Then
            jinst = New TouchJ2ME_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

