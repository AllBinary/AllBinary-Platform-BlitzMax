' Generated Code Do Not Modify
' package org.allbinary.input.motion.gesture.observer
' juses CompleteMotionGestureListenerInterface LogUtil CommonStrings CompleteMotionGestureInputEventHandler GameKeyFromMotionGestureEventListener MotionGestureConfigurationFactory MotionGestureConfiguration BasicArrayList MotionGestureToMotionGestureActionAssociation GameKeyCompleteMotionGestureInputEvent Exception

Type ResolveCompleteMotionGestureListener Extends JObject Implements CompleteMotionGestureListenerInterface
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ResolveCompleteMotionGestureListener()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_ResolveCompleteMotionGestureListener:ResolveCompleteMotionGestureListener()
        Self.jfields_ResolveCompleteMotionGestureListener()
        Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
        Self.logUtil_t.putF("MotionGesture to CompleteMotionGesture Reciever", Self, commonStrings_l.CONSTRUCTOR_t)
        CompleteMotionGestureInputEventHandler_S.getInstance().addListener(New GameKeyFromMotionGestureEventListener.jinit_GameKeyFromMotionGestureEventListener())
        Return Self
    End Method
    

    Method onMotionGestureCompleted(list:BasicArrayList)
        Local configuration:MotionGestureConfiguration = MotionGestureConfigurationFactory_S.getInstance()
        Local commandActionsList:BasicArrayList = configuration.getAssociateCommandActionsList()
        Local size:Int = commandActionsList.size()
        If 1 Then
            Local index:Int = size - 1
            #jl1
            While index >= 0
            Local association:MotionGestureToMotionGestureActionAssociation = MotionGestureToMotionGestureActionAssociation(commandActionsList.objectArray[index])
            If association.isMotionGestureArrayEquals(list) = True Then
                Local completeMotionGestureInputEvent:GameKeyCompleteMotionGestureInputEvent = GameKeyCompleteMotionGestureInputEvent(association.getCommandAction())
                CompleteMotionGestureInputEventHandler_S.getInstance().fireEvent(completeMotionGestureInputEvent)
                Exit jl1
            End If
                index :- 1
            Wend
        End If
    End Method
End Type

Type ResolveCompleteMotionGestureListener_S
    Global jinst:ResolveCompleteMotionGestureListener_S

    Function jc:ResolveCompleteMotionGestureListener_S()
        If jinst = Null Then
            jinst = New ResolveCompleteMotionGestureListener_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

