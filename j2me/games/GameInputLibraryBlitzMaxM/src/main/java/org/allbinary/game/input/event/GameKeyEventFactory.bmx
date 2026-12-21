' Generated Code Do Not Modify
' package org.allbinary.game.input.event
' juses NullUtil LogUtil GameKeyEvent InputFactory GameKeyEventSourceInterface Exception Input

Type GameKeyEventFactory Extends JObject
    Field logUtil_t:LogUtil
    Field TOUCH_BUTTON_SOURCE_ID:Int
    Field MOTION_GESTURE_SOURCE_ID:Int
    Field MAX_SOURCES_GameKeyEventFactory:Int
    Field ARRAY_GameKeyEventFactory:GameKeyEvent[][]

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GameKeyEventFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.TOUCH_BUTTON_SOURCE_ID = 2
        Self.MOTION_GESTURE_SOURCE_ID = 3
        Self.MAX_SOURCES_GameKeyEventFactory = 4
        Self.ARRAY_GameKeyEventFactory = GameKeyEventFactory_S.jnewArray2_GameKeyEvent(Self.MAX_SOURCES_GameKeyEventFactory, InputFactory_S.getInstance().MAX)
    End Method
    

    Method jinit_GameKeyEventFactory:GameKeyEventFactory()
        Self.jfields_GameKeyEventFactory()
        Return Self
    End Method
    

    Method init()
        Local nullUtil_l:NullUtil = NullUtil_S.getInstance()
        Local size:Int = InputFactory_S.getInstance().MAX
        If 1 Then
            Local index:Int = Self.MAX_SOURCES_GameKeyEventFactory
            #jl1
            While JR.preAddI(index, -1) >= 0
            If 1 Then
                Local index2:Int = size
                #jl2
                While JR.preAddI(index2, -1) >= 0
                Self.ARRAY_GameKeyEventFactory[index][index2] = GameKeyEvent_S.createEvent(nullUtil_l.NULL_OBJECT, index, index2)
                Wend
            End If
            Wend
        End If
    End Method
    

    Method getInstanceForKey:GameKeyEvent(anyType:GameKeyEventSourceInterface, key:Int)
        Local gameKeyEvent_l:GameKeyEvent = GameKeyEvent(JR.agetO(GameKeyEvent[](JR.agetO(Self.ARRAY_GameKeyEventFactory, anyType.getSourceId())), key))
        Return gameKeyEvent_l
    End Method
    

    Method getInstanceForInput:GameKeyEvent(anyType:GameKeyEventSourceInterface, input_l:Input)
        Local gameKeyEvent_l:GameKeyEvent = GameKeyEvent(JR.agetO(GameKeyEvent[](JR.agetO(Self.ARRAY_GameKeyEventFactory, anyType.getSourceId())), input_l.getId()))
        Return gameKeyEvent_l
    End Method
End Type

Type GameKeyEventFactory_S
    Global jinst:GameKeyEventFactory_S
    Field instance:Object

    Function jc:GameKeyEventFactory_S()
        If jinst = Null Then
            jinst = New GameKeyEventFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = NullUtil_S.getInstance().NULL_OBJECT
    End Method

    Function jnewArray2_GameKeyEvent:GameKeyEvent[][](a:Int, b:Int)
        Local result:GameKeyEvent[][] = New GameKeyEvent[][a]
        For Local i:Int = 0 Until a
            result[i] = New GameKeyEvent[b]
        Next
        Return result
    End Function
    

    Function getInstance:GameKeyEventFactory()
        If GameKeyEventFactory_S.jc().instance = NullUtil_S.getInstance().NULL_OBJECT Then
            GameKeyEventFactory_S.jc().instance = New GameKeyEventFactory.jinit_GameKeyEventFactory()
        End If
        Return GameKeyEventFactory(GameKeyEventFactory_S.jc().instance)
    End Function
End Type

