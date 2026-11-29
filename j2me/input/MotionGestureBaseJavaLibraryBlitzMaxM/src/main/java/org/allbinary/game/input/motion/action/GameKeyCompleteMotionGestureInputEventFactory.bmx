' Generated Code Do Not Modify
' package org.allbinary.game.input.motion.action
' juses LogUtil BasicArrayListD BasicArrayList GameKeyCompleteMotionGestureInputEvent StringMaker CommonLabels

Type GameKeyCompleteMotionGestureInputEventFactory Extends JObject
    Field logUtil_t:LogUtil
    Field eventList_GameKeyCompleteMotionGestureInputEventFactory:BasicArrayList

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GameKeyCompleteMotionGestureInputEventFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.eventList_GameKeyCompleteMotionGestureInputEventFactory = New BasicArrayListD.jinit_BasicArrayListD()
    End Method

    Method jinit_GameKeyCompleteMotionGestureInputEventFactory:GameKeyCompleteMotionGestureInputEventFactory()
        Self.jfields_GameKeyCompleteMotionGestureInputEventFactory()
        Return Self
    End Method
    

    Method add(gameKeyCompleteMotionGestureInputEvent_l:GameKeyCompleteMotionGestureInputEvent)
        Self.eventList_GameKeyCompleteMotionGestureInputEventFactory.add(gameKeyCompleteMotionGestureInputEvent_l)
    End Method
    

    Method updateAll()
        Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append(CommonLabels_S.getInstance().START_LABEL).appendint(Self.eventList_GameKeyCompleteMotionGestureInputEventFactory.size()).toString(), Self, "updateAll")
        If 1 Then
            Local index:Int = Self.eventList_GameKeyCompleteMotionGestureInputEventFactory.size() - 1
            #jl1
            While index >= 0
            Local gameKeyCompleteMotionGestureInputEvent_l:GameKeyCompleteMotionGestureInputEvent = GameKeyCompleteMotionGestureInputEvent(Self.eventList_GameKeyCompleteMotionGestureInputEventFactory.objectArray[index])
            gameKeyCompleteMotionGestureInputEvent_l.update()
                index :- 1
            Wend
        End If
    End Method
End Type

Type GameKeyCompleteMotionGestureInputEventFactory_S
    Global jinst:GameKeyCompleteMotionGestureInputEventFactory_S
    Field SINGLETON:GameKeyCompleteMotionGestureInputEventFactory

    Function jc:GameKeyCompleteMotionGestureInputEventFactory_S()
        If jinst = Null Then
            jinst = New GameKeyCompleteMotionGestureInputEventFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.SINGLETON = New GameKeyCompleteMotionGestureInputEventFactory.jinit_GameKeyCompleteMotionGestureInputEventFactory()
    End Method
    

    Function getInstance:GameKeyCompleteMotionGestureInputEventFactory()
        Return GameKeyCompleteMotionGestureInputEventFactory_S.jc().SINGLETON
    End Function
End Type

