' Generated Code Do Not Modify
' package org.allbinary.input.motion.gesture.observer
' juses MotionGestureEventListener LogUtil CommonStrings TouchMotionGestureFactory MotionGestureInput BasicArrayListD BasicArrayList CompleteMotionGestureListenerInterface ForcedLogUtil AllBinaryEventObject MotionGestureEvent StringMaker StringUtil Exception

Type ReleaseControlledMotionGestureListener Extends JObject Implements MotionGestureEventListener
    Field logUtil_t:LogUtil
    Field commonStrings_ReleaseControlledMotionGestureListener_t:CommonStrings
    Field currentMotionGesture_ReleaseControlledMotionGestureListener:MotionGestureInput
    Field isMouseGestureOccurring_ReleaseControlledMotionGestureListener:Int
    Field motionGestureCollection_ReleaseControlledMotionGestureListener:BasicArrayList
    Field signed_ReleaseControlledMotionGestureListener:CompleteMotionGestureListenerInterface

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ReleaseControlledMotionGestureListener()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_ReleaseControlledMotionGestureListener_t = CommonStrings_S.getInstance()
        Self.currentMotionGesture_ReleaseControlledMotionGestureListener = TouchMotionGestureFactory_S.getInstance().NO_MOTION
        Self.isMouseGestureOccurring_ReleaseControlledMotionGestureListener = False
        Self.motionGestureCollection_ReleaseControlledMotionGestureListener = New BasicArrayListD.jinit_BasicArrayListD()
    End Method
    

    Method jinit_ReleaseControlledMotionGestureListener:ReleaseControlledMotionGestureListener(signed:CompleteMotionGestureListenerInterface)
        Self.jfields_ReleaseControlledMotionGestureListener()
        Self.logUtil_t.putF(Self.commonStrings_ReleaseControlledMotionGestureListener_t.START, Self, Self.commonStrings_ReleaseControlledMotionGestureListener_t.CONSTRUCTOR_t)
        Self.signed_ReleaseControlledMotionGestureListener = signed
        Return Self
    End Method
    

    Method onEvent(eventObject:AllBinaryEventObject)
        ForcedLogUtil_S.log(Self.commonStrings_ReleaseControlledMotionGestureListener_t.NOT_IMPLEMENTED, Self)
    End Method
    

    Method onUpMotionGestureEvent(ev:MotionGestureEvent)
        Self.onMotionGestureEvent(ev)
    End Method
    

    Method onDownMotionGestureEvent(ev:MotionGestureEvent)
        Self.onMotionGestureEvent(ev)
    End Method
    

    Method onLeftMotionGestureEvent(ev:MotionGestureEvent)
        Self.onMotionGestureEvent(ev)
    End Method
    

    Method onRightMotionGestureEvent(ev:MotionGestureEvent)
        Self.onMotionGestureEvent(ev)
    End Method
    

    Method onDiagonalDownRightMotionGestureEvent(ev:MotionGestureEvent)
        Self.onMotionGestureEvent(ev)
    End Method
    

    Method onDiagonalDownLeftMotionGestureEvent(ev:MotionGestureEvent)
        Self.onMotionGestureEvent(ev)
    End Method
    

    Method onDiagonalUpRightMotionGestureEvent(ev:MotionGestureEvent)
        Self.onMotionGestureEvent(ev)
    End Method
    

    Method onDiagonalUpLeftMotionGestureEvent(ev:MotionGestureEvent)
        Self.onMotionGestureEvent(ev)
    End Method
    

    Method onPressedMotionGestureEvent(ev:MotionGestureEvent)
        Self.isMouseGestureOccurring_ReleaseControlledMotionGestureListener = True
        Self.currentMotionGesture_ReleaseControlledMotionGestureListener = TouchMotionGestureFactory_S.getInstance().NO_MOTION
        Self.onMotionGestureEvent(ev)
    End Method
    

    Method onScrolledMotionGestureEvent(motionGestureEvent_l:MotionGestureEvent)
    End Method
    

    Method released(ev:MotionGestureEvent)
        Try
            If Self.isMouseGestureOccurring_ReleaseControlledMotionGestureListener = False Then
                Return
            End If
            Self.isMouseGestureOccurring_ReleaseControlledMotionGestureListener = False
            Self.signed_ReleaseControlledMotionGestureListener.onMotionGestureCompleted(Self.motionGestureCollection_ReleaseControlledMotionGestureListener)
            Self.motionGestureCollection_ReleaseControlledMotionGestureListener.clear()
        Catch e:Exception
            Self.logUtil_t.put(New StringMaker.jinit_StringMaker().append(Self.commonStrings_ReleaseControlledMotionGestureListener_t.EXCEPTION_LABEL).append(StringUtil_S.getInstance().toString(ev.getMotionGesture())).toString(), Self, "release", e)
        End Try
    End Method
    

    Method onMotionGestureEvent(ev:MotionGestureEvent)
        If Self.isMouseGestureOccurring_ReleaseControlledMotionGestureListener = False Then
            Return
        End If
        Local motionGestureInput_l:MotionGestureInput = ev.getMotionGesture()
        If motionGestureInput_l = TouchMotionGestureFactory_S.getInstance().PRESSED Then
            Self.onPressedMotionGestureEvent(ev)
        ElseIf motionGestureInput_l = TouchMotionGestureFactory_S.getInstance().RELEASED Then
            Self.released(ev)
        Else
            If Self.currentMotionGesture_ReleaseControlledMotionGestureListener <> motionGestureInput_l Then
                Self.currentMotionGesture_ReleaseControlledMotionGestureListener = motionGestureInput_l
                Self.motionGestureCollection_ReleaseControlledMotionGestureListener.add(ev.getMotionGesture())
            End If
        End If
    End Method
End Type

Type ReleaseControlledMotionGestureListener_S
    Global jinst:ReleaseControlledMotionGestureListener_S

    Function jc:ReleaseControlledMotionGestureListener_S()
        If jinst = Null Then
            jinst = New ReleaseControlledMotionGestureListener_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

