' Generated Code Do Not Modify
' package org.allbinary.input.motion.button
' juses Input GameKeyEventSourceInterface LogUtil GameKeyEventFactory GameKeyEvent InputFactory GameKey CommonStrings Exception InputToGameKeyMapping

Type TouchButtonInput Extends Input Implements GameKeyEventSourceInterface
    Field logUtil_t:LogUtil
    Field gameKeyEventFactory_TouchButtonInput_t:GameKeyEventFactory
    Field TOUCH_BUTTON_SOURCE_ID_TouchButtonInput:Int
    Field gameKeyEvent_TouchButtonInput_t:GameKeyEvent

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_TouchButtonInput()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.gameKeyEventFactory_TouchButtonInput_t = GameKeyEventFactory_S.getInstance()
        Self.TOUCH_BUTTON_SOURCE_ID_TouchButtonInput = Self.gameKeyEventFactory_TouchButtonInput_t.TOUCH_BUTTON_SOURCE_ID
        Self.gameKeyEvent_TouchButtonInput_t = GameKeyEvent_S.jc().NONE
    End Method
    

    Method jinit_TouchButtonInput:TouchButtonInput(id:Int, name:String)
        Self.jinit_Input(id, name)
        Self.jfields_TouchButtonInput()
        Local inputFactory_l:InputFactory = InputFactory_S.getInstance()
        inputFactory_l.add(Self.getId(), Self)
        Return Self
    End Method
    

    Method update(inputToGameKeyMapping_l:InputToGameKeyMapping)
        Try
            Local gameKey_l:GameKey = inputToGameKeyMapping_l.getInstance(Self.getId())
            Self.gameKeyEvent_TouchButtonInput_t = Self.gameKeyEventFactory_TouchButtonInput_t.getInstanceForInput(Self, gameKey_l)
        Catch e:Exception
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            Self.logUtil_t.put(commonStrings_l.EXCEPTION_t, Self, commonStrings_l.UPDATE, e)
        End Try
    End Method
    

    Method getSourceId:Int()
        Return Self.TOUCH_BUTTON_SOURCE_ID_TouchButtonInput
    End Method
    

    Method getGameKeyEvent:GameKeyEvent()
        Return Self.gameKeyEvent_TouchButtonInput_t
    End Method
End Type

Type TouchButtonInput_S
    Global jinst:TouchButtonInput_S

    Function jc:TouchButtonInput_S()
        If jinst = Null Then
            jinst = New TouchButtonInput_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

