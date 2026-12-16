' Generated Code Do Not Modify
' package org.allbinary.input.motion.gesture.observer
' juses MotionGestureEventListener LogUtil CommonStrings BasicArrayListD BasicArrayList CompleteMotionGestureListenerInterface ForcedLogUtil AllBinaryEventObject MotionGestureEvent StringMaker StringUtil Exception MotionGestureInput TouchMotionGestureFactory

Type GameMotionGestureListener Extends JObject Implements MotionGestureEventListener
    Field logUtil_t:LogUtil
    Field commonStrings_GameMotionGestureListener_t:CommonStrings
    Field motionGestureCollection_GameMotionGestureListener:BasicArrayList
    Field touchGestureCollection_GameMotionGestureListener:BasicArrayList
    Field signed_GameMotionGestureListener:CompleteMotionGestureListenerInterface

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GameMotionGestureListener()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_GameMotionGestureListener_t = CommonStrings_S.getInstance()
        Self.motionGestureCollection_GameMotionGestureListener = New BasicArrayListD.jinit_BasicArrayListD()
        Self.touchGestureCollection_GameMotionGestureListener = New BasicArrayListD.jinit_BasicArrayListD()
    End Method
    

    Method jinit_GameMotionGestureListener:GameMotionGestureListener(signed:CompleteMotionGestureListenerInterface)
        Self.jfields_GameMotionGestureListener()
        Self.logUtil_t.putF(Self.commonStrings_GameMotionGestureListener_t.START, Self, Self.commonStrings_GameMotionGestureListener_t.CONSTRUCTOR_t)
        Self.signed_GameMotionGestureListener = signed
        Return Self
    End Method
    

    Method onEvent(eventObject:AllBinaryEventObject)
        ForcedLogUtil_S.log(Self.commonStrings_GameMotionGestureListener_t.NOT_IMPLEMENTED, Self)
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
        Self.touchGestureCollection_GameMotionGestureListener.add(ev.getMotionGesture())
    End Method
    

    Method released(ev:MotionGestureEvent)
        Try
            Self.touchGestureCollection_GameMotionGestureListener.add(ev.getMotionGesture())
            Self.signed_GameMotionGestureListener.onMotionGestureCompleted(Self.touchGestureCollection_GameMotionGestureListener)
            Self.touchGestureCollection_GameMotionGestureListener.clear()
        Catch e:Exception
            Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
            stringBuffer.append(Self.commonStrings_GameMotionGestureListener_t.EXCEPTION_LABEL)
            stringBuffer.append(StringUtil_S.getInstance().toString(ev.getMotionGesture()))
            Self.logUtil_t.put(stringBuffer.toString(), Self, "release", e)
        End Try
    End Method
    

    Method onScrolledMotionGestureEvent(motionGestureEvent_l:MotionGestureEvent)
    End Method
    

    Method onMotionGestureEvent(ev:MotionGestureEvent)
        Try
            Local motionGestureInput_l:MotionGestureInput = ev.getMotionGesture()
            If motionGestureInput_l = TouchMotionGestureFactory_S.getInstance().PRESSED Then
                Self.onPressedMotionGestureEvent(ev)
            ElseIf motionGestureInput_l = TouchMotionGestureFactory_S.getInstance().RELEASED Then
                Self.released(ev)
            Else
                Self.motionGestureCollection_GameMotionGestureListener.add(motionGestureInput_l)
                Self.signed_GameMotionGestureListener.onMotionGestureCompleted(Self.motionGestureCollection_GameMotionGestureListener)
                Self.motionGestureCollection_GameMotionGestureListener.clear()
                Self.touchGestureCollection_GameMotionGestureListener.clear()
            End If
        Catch e:Exception
            Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
            stringBuffer.append(Self.commonStrings_GameMotionGestureListener_t.EXCEPTION_LABEL)
            stringBuffer.append(StringUtil_S.getInstance().toString(ev.getMotionGesture()))
            Self.logUtil_t.put(stringBuffer.toString(), Self, "onMotionGestureEvent", e)
        End Try
    End Method
End Type

Type GameMotionGestureListener_S
    Global jinst:GameMotionGestureListener_S

    Function jc:GameMotionGestureListener_S()
        If jinst = Null Then
            jinst = New GameMotionGestureListener_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

