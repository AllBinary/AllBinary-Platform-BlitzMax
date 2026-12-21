' Generated Code Do Not Modify
' package org.allbinary.input
' juses AnalogLocationInputProcessor GameKeyEventSourceInterface LogUtil GameInputProcessor GameKeyFactory GameKeyEvent GameKeyEventFactory CommonStrings Exception CustomGPoint AllBinaryLayerManager AnalogLocationInput

Type DirectionalAnalogLocationInputProcessor Extends AnalogLocationInputProcessor Implements GameKeyEventSourceInterface
    Field logUtil_t:LogUtil
    Field inputProcessorArray_DirectionalAnalogLocationInputProcessor:GameInputProcessor[]
    Field gameKeyFactory_DirectionalAnalogLocationInputProcessor_t:GameKeyFactory
    Field leftGameKeyEvent_DirectionalAnalogLocationInputProcessor:GameKeyEvent
    Field rightGameKeyEvent_DirectionalAnalogLocationInputProcessor:GameKeyEvent
    Field upGameKeyEvent_DirectionalAnalogLocationInputProcessor:GameKeyEvent
    Field downGameKeyEvent_DirectionalAnalogLocationInputProcessor:GameKeyEvent
    Field leftTriggerGameKeyEvent_DirectionalAnalogLocationInputProcessor:GameKeyEvent
    Field rightTriggerGameKeyEvent_DirectionalAnalogLocationInputProcessor:GameKeyEvent

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_DirectionalAnalogLocationInputProcessor()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.gameKeyFactory_DirectionalAnalogLocationInputProcessor_t = GameKeyFactory_S.getInstance()
        Self.leftGameKeyEvent_DirectionalAnalogLocationInputProcessor = GameKeyEvent_S.jc().NONE
        Self.rightGameKeyEvent_DirectionalAnalogLocationInputProcessor = GameKeyEvent_S.jc().NONE
        Self.upGameKeyEvent_DirectionalAnalogLocationInputProcessor = GameKeyEvent_S.jc().NONE
        Self.downGameKeyEvent_DirectionalAnalogLocationInputProcessor = GameKeyEvent_S.jc().NONE
        Self.leftTriggerGameKeyEvent_DirectionalAnalogLocationInputProcessor = GameKeyEvent_S.jc().NONE
        Self.rightTriggerGameKeyEvent_DirectionalAnalogLocationInputProcessor = GameKeyEvent_S.jc().NONE
    End Method
    

    Method jinit_DirectionalAnalogLocationInputProcessor:DirectionalAnalogLocationInputProcessor(inputProcessorArray:GameInputProcessor[])
        Self.jinit_AnalogLocationInputProcessor()
        Self.jfields_DirectionalAnalogLocationInputProcessor()
        Self.inputProcessorArray_DirectionalAnalogLocationInputProcessor = inputProcessorArray
        Try
            Self.leftGameKeyEvent_DirectionalAnalogLocationInputProcessor = GameKeyEventFactory_S.getInstance().getInstanceForInput(Self, Self.gameKeyFactory_DirectionalAnalogLocationInputProcessor_t.LEFT)
            Self.rightGameKeyEvent_DirectionalAnalogLocationInputProcessor = GameKeyEventFactory_S.getInstance().getInstanceForInput(Self, Self.gameKeyFactory_DirectionalAnalogLocationInputProcessor_t.RIGHT)
            Self.upGameKeyEvent_DirectionalAnalogLocationInputProcessor = GameKeyEventFactory_S.getInstance().getInstanceForInput(Self, Self.gameKeyFactory_DirectionalAnalogLocationInputProcessor_t.UP)
            Self.downGameKeyEvent_DirectionalAnalogLocationInputProcessor = GameKeyEventFactory_S.getInstance().getInstanceForInput(Self, Self.gameKeyFactory_DirectionalAnalogLocationInputProcessor_t.DOWN)
            Self.leftTriggerGameKeyEvent_DirectionalAnalogLocationInputProcessor = GameKeyEventFactory_S.getInstance().getInstanceForInput(Self, Self.gameKeyFactory_DirectionalAnalogLocationInputProcessor_t.KEY_NUM0)
            Self.rightTriggerGameKeyEvent_DirectionalAnalogLocationInputProcessor = GameKeyEventFactory_S.getInstance().getInstanceForInput(Self, Self.gameKeyFactory_DirectionalAnalogLocationInputProcessor_t.KEY_NUM5)
        Catch e:Exception
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            Self.logUtil_t.put(commonStrings_l.EXCEPTION_t, Self, commonStrings_l.CONSTRUCTOR_t, e)
        End Try
        Return Self
    End Method
    

    Method process(allbinaryLayerManager_l:AllBinaryLayerManager, analogLocationInput_l:AnalogLocationInput)
        Try
            Local customGPoint_l:CustomGPoint
            customGPoint_l = analogLocationInput_l.getCustomGPoint()
            Local x:Int = customGPoint_l.getX()
            Local y:Int = customGPoint_l.getY()
            Local leftTrigger:Int = analogLocationInput_l.getLeftTrigger()
            Local rightTrigger:Int = analogLocationInput_l.getRightTrigger()
            If x < 0 Then
                GameInputProcessor(JR.agetO(Self.inputProcessorArray_DirectionalAnalogLocationInputProcessor, Self.leftGameKeyEvent_DirectionalAnalogLocationInputProcessor.getKey())).processAnalog(allbinaryLayerManager_l, Self.leftGameKeyEvent_DirectionalAnalogLocationInputProcessor, x)
            ElseIf x > 0 Then
                GameInputProcessor(JR.agetO(Self.inputProcessorArray_DirectionalAnalogLocationInputProcessor, Self.rightGameKeyEvent_DirectionalAnalogLocationInputProcessor.getKey())).processAnalog(allbinaryLayerManager_l, Self.rightGameKeyEvent_DirectionalAnalogLocationInputProcessor, x)
            End If
            If y < 0 Then
                GameInputProcessor(JR.agetO(Self.inputProcessorArray_DirectionalAnalogLocationInputProcessor, Self.downGameKeyEvent_DirectionalAnalogLocationInputProcessor.getKey())).processAnalog(allbinaryLayerManager_l, Self.downGameKeyEvent_DirectionalAnalogLocationInputProcessor, y)
            ElseIf y > 0 Then
                GameInputProcessor(JR.agetO(Self.inputProcessorArray_DirectionalAnalogLocationInputProcessor, Self.upGameKeyEvent_DirectionalAnalogLocationInputProcessor.getKey())).processAnalog(allbinaryLayerManager_l, Self.upGameKeyEvent_DirectionalAnalogLocationInputProcessor, y)
            End If
            If leftTrigger > 0 Then
                GameInputProcessor(JR.agetO(Self.inputProcessorArray_DirectionalAnalogLocationInputProcessor, Self.leftTriggerGameKeyEvent_DirectionalAnalogLocationInputProcessor.getKey())).processAnalog(allbinaryLayerManager_l, Self.leftTriggerGameKeyEvent_DirectionalAnalogLocationInputProcessor, leftTrigger)
            End If
            If rightTrigger > 0 Then
                GameInputProcessor(JR.agetO(Self.inputProcessorArray_DirectionalAnalogLocationInputProcessor, Self.rightTriggerGameKeyEvent_DirectionalAnalogLocationInputProcessor.getKey())).processAnalog(allbinaryLayerManager_l, Self.rightTriggerGameKeyEvent_DirectionalAnalogLocationInputProcessor, rightTrigger)
            End If
        Catch e:Exception
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            Self.logUtil_t.put("Unable to process analog input", Self, commonStrings_l.PROCESS_t, e)
        End Try
    End Method
    

    Method getSourceId:Int()
        Return 0
    End Method
End Type

Type DirectionalAnalogLocationInputProcessor_S
    Global jinst:DirectionalAnalogLocationInputProcessor_S

    Function jc:DirectionalAnalogLocationInputProcessor_S()
        If jinst = Null Then
            jinst = New DirectionalAnalogLocationInputProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

