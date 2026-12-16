' Generated Code Do Not Modify
' package org.allbinary.game.displayable.canvas
' juses InputProcessor LogUtil AllBinaryGameCanvas DownGameKeyEventHandler UpGameKeyEventHandler DownKeyEventHandler SmallIntegerSingletonFactory PlatformInputMappingFactory InputToGameKeyMapping GameKeyFactory GameKey GameKeyEventFactory StringMaker GameKeyEvent JInteger Exception Canvas GameKeyEventSourceInterface

Type GameCanvasInputProcessor Extends InputProcessor
    Field logUtil_t:LogUtil
    Field allBinaryGameCanvas_GameCanvasInputProcessor_t:AllBinaryGameCanvas
    Field downGameKeyEventHandler_GameCanvasInputProcessor_t:DownGameKeyEventHandler
    Field upGameKeyEventHandler_GameCanvasInputProcessor_t:UpGameKeyEventHandler
    Field downKeyEventHandler_GameCanvasInputProcessor_t:DownKeyEventHandler
    Field smallIntegerSingletonFactory_GameCanvasInputProcessor_t:SmallIntegerSingletonFactory
    Field inputToGameKeyMapping_GameCanvasInputProcessor_t:InputToGameKeyMapping
    Field NONE_GameCanvasInputProcessor:GameKey
    Field gameKeyEventFactory_GameCanvasInputProcessor_t:GameKeyEventFactory

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GameCanvasInputProcessor()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.downGameKeyEventHandler_GameCanvasInputProcessor_t = DownGameKeyEventHandler_S.getInstance()
        Self.upGameKeyEventHandler_GameCanvasInputProcessor_t = UpGameKeyEventHandler_S.getInstance()
        Self.downKeyEventHandler_GameCanvasInputProcessor_t = DownKeyEventHandler_S.getInstance()
        Self.smallIntegerSingletonFactory_GameCanvasInputProcessor_t = SmallIntegerSingletonFactory_S.getInstance()
        Self.inputToGameKeyMapping_GameCanvasInputProcessor_t = PlatformInputMappingFactory_S.getInstance().getPersistentInputMappingInstance().getInputMapping()
        Self.NONE_GameCanvasInputProcessor = GameKeyFactory_S.getInstance().NONE
        Self.gameKeyEventFactory_GameCanvasInputProcessor_t = GameKeyEventFactory_S.getInstance()
    End Method
    

    Method jinit_GameCanvasInputProcessor:GameCanvasInputProcessor(allBinaryGameCanvas_l:AllBinaryGameCanvas)
        Self.jinit_InputProcessor()
        Self.jfields_GameCanvasInputProcessor()
        Self.allBinaryGameCanvas_GameCanvasInputProcessor_t = allBinaryGameCanvas_l
        Self.inputToGameKeyMapping_GameCanvasInputProcessor_t.init(Self.allBinaryGameCanvas_GameCanvasInputProcessor_t)
        Return Self
    End Method
    

    Method keyPressedByDevice(keyCode:Int, deviceId:Int)
        Try
            Local gameKey_l:GameKey = Self.inputToGameKeyMapping_GameCanvasInputProcessor_t.getInstanceForCanvas(Self.allBinaryGameCanvas_GameCanvasInputProcessor_t, keyCode)
            If gameKey_l <> Self.NONE_GameCanvasInputProcessor Then
                Local gameKeyEvent_l:GameKeyEvent = Self.gameKeyEventFactory_GameCanvasInputProcessor_t.getInstanceForInput(Self.allBinaryGameCanvas_GameCanvasInputProcessor_t, gameKey_l)
                Self.downGameKeyEventHandler_GameCanvasInputProcessor_t.fireEvent(gameKeyEvent_l)
                Self.downGameKeyEventHandler_GameCanvasInputProcessor_t.getInstanceForDevice(deviceId).fireEvent(gameKeyEvent_l)
            Else
                Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append(Self.gameInputStrings_t.NO_KEY).appendint(keyCode).toString(), Self, Self.gameInputStrings_t.ADD_KEY_EVENT)
            End If
            Local keyCodeAsInteger:JInteger = JR.boxInteger(Self.smallIntegerSingletonFactory_GameCanvasInputProcessor_t.getAtNoThrow(keyCode))
            Self.downKeyEventHandler_GameCanvasInputProcessor_t.fireEventI(keyCodeAsInteger)
            Self.downKeyEventHandler_GameCanvasInputProcessor_t.getInstanceForDevice(deviceId).fireEventI(keyCodeAsInteger)
        Catch e:Exception
            Self.logUtil_t.put("Key Event Error", Self, Self.gameInputStrings_t.ADD_KEY_EVENT, e)
        End Try
    End Method
    

    Method keyReleasedByDevice(canvas_l:Canvas, keyCode:Int, deviceId:Int)
        Self.removeGameKeyEvent(canvas_l, keyCode, deviceId, False)
    End Method
    

    Method removeGameKeyEvent(canvas_l:Canvas, keyCode:Int, deviceId:Int, repeated:Int)
        Try
            Local gameKey_l:GameKey = Self.inputToGameKeyMapping_GameCanvasInputProcessor_t.getInstanceForCanvas(canvas_l, keyCode)
            If gameKey_l <> Self.NONE_GameCanvasInputProcessor Then
                Local gameKeyEventSourceInterface_l:GameKeyEventSourceInterface = GameKeyEventSourceInterface(canvas_l)
                Local gameKeyEvent_l:GameKeyEvent = Self.gameKeyEventFactory_GameCanvasInputProcessor_t.getInstanceForInput(gameKeyEventSourceInterface_l, gameKey_l)
                Self.upGameKeyEventHandler_GameCanvasInputProcessor_t.fireEvent(gameKeyEvent_l)
                Self.upGameKeyEventHandler_GameCanvasInputProcessor_t.getInstanceForDevice(deviceId).fireEvent(gameKeyEvent_l)
            Else
                Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append(Self.gameInputStrings_t.NO_KEY).appendint(keyCode).toString(), Self, Self.gameInputStrings_t.REMOVE_KEY_EVENT)
            End If
        Catch e:Exception
            Self.logUtil_t.put("Key Event Error", Self, Self.gameInputStrings_t.REMOVE_KEY_EVENT, e)
        End Try
    End Method
End Type

Type GameCanvasInputProcessor_S
    Global jinst:GameCanvasInputProcessor_S

    Function jc:GameCanvasInputProcessor_S()
        If jinst = Null Then
            jinst = New GameCanvasInputProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

