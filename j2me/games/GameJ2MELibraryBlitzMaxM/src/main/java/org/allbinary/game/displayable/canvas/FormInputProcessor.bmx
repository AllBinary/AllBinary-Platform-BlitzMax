' Generated Code Do Not Modify
' package org.allbinary.game.displayable.canvas
' juses InputProcessor LogUtil CommonStrings GameKeyEventFactory DownKeyEventHandler UpGameKeyEventHandler InputFactory PlatformKeyFactory AllBinaryGameCanvas PreLogUtil StringMaker CommonSeps Input GameKeyEvent Exception GameKeyFactory GameKey GameKeyEventSourceInterface Canvas

Type FormInputProcessor Extends InputProcessor
    Field logUtil_t:LogUtil
    Field commonStrings_t:CommonStrings
    Field gameKeyEventFactory_FormInputProcessor_t:GameKeyEventFactory
    Field downKeyEventHandler_FormInputProcessor_t:DownKeyEventHandler
    Field upGameKeyEventHandler_FormInputProcessor_t:UpGameKeyEventHandler
    Field inputFactory_FormInputProcessor_t:InputFactory
    Field platformKeyFactory_FormInputProcessor_t:PlatformKeyFactory
    Field allBinaryGameCanvas_FormInputProcessor_t:AllBinaryGameCanvas

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_FormInputProcessor()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
        Self.gameKeyEventFactory_FormInputProcessor_t = GameKeyEventFactory_S.getInstance()
        Self.downKeyEventHandler_FormInputProcessor_t = DownKeyEventHandler_S.getInstance()
        Self.upGameKeyEventHandler_FormInputProcessor_t = UpGameKeyEventHandler_S.getInstance()
        Self.inputFactory_FormInputProcessor_t = InputFactory_S.getInstance()
        Self.platformKeyFactory_FormInputProcessor_t = PlatformKeyFactory_S.getInstance()
    End Method
    

    Method jinit_FormInputProcessor:FormInputProcessor(allBinaryGameCanvas_l:AllBinaryGameCanvas)
        Self.jinit_InputProcessor()
        Self.jfields_FormInputProcessor()
        Self.allBinaryGameCanvas_FormInputProcessor_t = allBinaryGameCanvas_l
        Return Self
    End Method
    

    Method keyPressedByDevice(keyCode:Int, deviceId:Int)
        Try
            PreLogUtil_S.put(New StringMaker.jinit_StringMaker().append(Self.inputFactory_FormInputProcessor_t.KEY_CODE_LABEL).appendint(keyCode).append(CommonSeps_S.getInstance().SPACE).append(Self.inputFactory_FormInputProcessor_t.DEVICE_ID_LABEL).appendint(deviceId).toString(), Self, Self.gameInputStrings_t.KEY_PRESSED)
            Local input_l:Input = Self.inputFactory_FormInputProcessor_t.getInstanceById(keyCode)
            Local gameKeyEvent_l:GameKeyEvent = Self.gameKeyEventFactory_FormInputProcessor_t.getInstanceForInput(Self.allBinaryGameCanvas_FormInputProcessor_t, input_l)
            Self.downKeyEventHandler_FormInputProcessor_t.fireEventForGameKeyEvent(gameKeyEvent_l)
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION_t, Self, Self.gameInputStrings_t.ADD_KEY_EVENT, e)
        End Try
    End Method
    

    Method keyReleasedByDevice(canvas_l:Canvas, keyCode:Int, deviceId:Int)
        Try
            Local input_l:Input = Self.inputFactory_FormInputProcessor_t.getInstanceById(keyCode)
            If Self.platformKeyFactory_FormInputProcessor_t.isEnter(input_l) Then
                PreLogUtil_S.put(New StringMaker.jinit_StringMaker().append(Self.inputFactory_FormInputProcessor_t.KEY_CODE_LABEL).appendint(keyCode).append(CommonSeps_S.getInstance().SPACE).append(Self.inputFactory_FormInputProcessor_t.DEVICE_ID_LABEL).appendint(deviceId).toString(), Self, Self.gameInputStrings_t.KEY_RELEASED)
                Local gameKey_l:GameKey = GameKeyFactory_S.getInstance().KEY_NUM0
                Local gameKeyEventSourceInterface_l:GameKeyEventSourceInterface = GameKeyEventSourceInterface(canvas_l)
                Local gameKeyEvent_l:GameKeyEvent = Self.gameKeyEventFactory_FormInputProcessor_t.getInstanceForInput(gameKeyEventSourceInterface_l, gameKey_l)
                Self.upGameKeyEventHandler_FormInputProcessor_t.fireEvent(gameKeyEvent_l)
                Self.upGameKeyEventHandler_FormInputProcessor_t.getInstanceForDevice(deviceId).fireEvent(gameKeyEvent_l)
            End If
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION_t, Self, Self.gameInputStrings_t.ADD_KEY_EVENT, e)
        End Try
    End Method
End Type

Type FormInputProcessor_S
    Global jinst:FormInputProcessor_S

    Function jc:FormInputProcessor_S()
        If jinst = Null Then
            jinst = New FormInputProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

