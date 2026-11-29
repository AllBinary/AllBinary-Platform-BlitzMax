' Generated Code Do Not Modify
' package org.allbinary.game.input
' juses BasicEventHandler BasicArrayListD BasicArrayList CompleteMotionGestureInputEventListener EventListenerInterface CompleteMotionGestureInputEvent EventStrings Exception AllBinaryEventObject CompleteMotionGestureInputEventListenerInterface

Type CompleteMotionGestureInputEventHandler Extends BasicEventHandler
    Field list_CompleteMotionGestureInputEventHandler:BasicArrayList

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_CompleteMotionGestureInputEventHandler()
        Self.list_CompleteMotionGestureInputEventHandler = New BasicArrayListD.jinit_BasicArrayListD()
    End Method
    

    Method jinit_CompleteMotionGestureInputEventHandler:CompleteMotionGestureInputEventHandler()
        Self.jinit_BasicEventHandler()
        Self.jfields_CompleteMotionGestureInputEventHandler()
        Return Self
    End Method
    

    Method addListener(completeMotionGestureInputEventListener_l:CompleteMotionGestureInputEventListener)
        If (Not Self.list_CompleteMotionGestureInputEventHandler.contains(completeMotionGestureInputEventListener_l)) Then
            Self.list_CompleteMotionGestureInputEventHandler.add(completeMotionGestureInputEventListener_l)
        End If
    End Method
    

    Method removeAllListeners()
        Self.list_CompleteMotionGestureInputEventHandler.clear()
        Super.removeAllListeners()
    End Method
    

    Method removeListener(eventListenerInterface_l:EventListenerInterface)
        Self.list_CompleteMotionGestureInputEventHandler.remove(eventListenerInterface_l)
        Super.removeListener(eventListenerInterface_l)
    End Method
    

    Method fireEvent(eventObject:AllBinaryEventObject)
        If 1 Then
            Local index:Int = Self.list_CompleteMotionGestureInputEventHandler.size()
            #jl1
            While JR.preAddI(index, -1) >= 0
            Try
                Local completeMotionGestureInputEventListener_l:CompleteMotionGestureInputEventListener = CompleteMotionGestureInputEventListener(Self.list_CompleteMotionGestureInputEventHandler.objectArray[index])
                completeMotionGestureInputEventListener_l.onCompleteMotionGestureInputEvent(CompleteMotionGestureInputEvent(eventObject))
            Catch e:Exception
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, EventStrings_S.getInstance().FIRE_EVENT, e)
            End Try
            Wend
        End If
        Super.fireEvent(eventObject)
    End Method
    

    Method process(eventObject:AllBinaryEventObject, eventListenerInterface_l:EventListenerInterface)
        Local completeMotionGestureInputEventListenerInterface_l:CompleteMotionGestureInputEventListenerInterface = CompleteMotionGestureInputEventListenerInterface(eventListenerInterface_l)
        completeMotionGestureInputEventListenerInterface_l.onCompleteMotionGestureInputEvent(CompleteMotionGestureInputEvent(eventObject))
    End Method
End Type

Type CompleteMotionGestureInputEventHandler_S
    Global jinst:CompleteMotionGestureInputEventHandler_S
    Field SINGLETON:CompleteMotionGestureInputEventHandler

    Function jc:CompleteMotionGestureInputEventHandler_S()
        If jinst = Null Then
            jinst = New CompleteMotionGestureInputEventHandler_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.SINGLETON = New CompleteMotionGestureInputEventHandler.jinit_CompleteMotionGestureInputEventHandler()
    End Method
    

    Function getInstance:CompleteMotionGestureInputEventHandler()
        Return CompleteMotionGestureInputEventHandler_S.jc().SINGLETON
    End Function
End Type

