' Generated Code Do Not Modify
' package org.allbinary.game.displayable.canvas
' juses GameCommandCanvas InputMappingInterface ProcessPaintable Command StringUtil InputMappingHelpPaintable ColorFillBasePaintable PersistentInputMapping GameKeyFactory GameKey AbeClientInformationInterface Input Exception PlatformInputMappingFactory ColorFillPaintableFactory CommandListener AllBinaryGameLayerManager HelpPaintable GameCommandsFactory GameInputMappingInstructionsCanvas InputFactory StringMaker JInteger BasicArrayList Graphics

Type GameInputMappingCanvas Extends GameCommandCanvas Implements InputMappingInterface
    Field paintable_GameInputMappingCanvas:ProcessPaintable
    Field helpPaintable_GameInputMappingCanvas:InputMappingHelpPaintable
    Field colorFillPaintable:ColorFillBasePaintable
    Field inputMapping_GameInputMappingCanvas:PersistentInputMapping
    Field NONE_GameInputMappingCanvas:GameKey
    Field abeClientInformation_GameInputMappingCanvas:AbeClientInformationInterface
    Field selectedGameKey_GameInputMappingCanvas:GameKey
    Field selectedInput_GameInputMappingCanvas:Input
    Field inputFactory_GameInputMappingCanvas_t:InputFactory

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GameInputMappingCanvas()
        Self.NONE_GameInputMappingCanvas = GameKeyFactory_S.getInstance().NONE
        Self.selectedGameKey_GameInputMappingCanvas = Self.NONE_GameInputMappingCanvas
        Self.selectedInput_GameInputMappingCanvas = Self.NONE_GameInputMappingCanvas
        Self.inputFactory_GameInputMappingCanvas_t = InputFactory_S.getInstance()
    End Method
    

    Method jinit_GameInputMappingCanvas:GameInputMappingCanvas(abeClientInformation:AbeClientInformationInterface, commandListener_l:CommandListener, allBinaryGameLayerManager_l:AllBinaryGameLayerManager, helpPaintable_l:HelpPaintable)
        Self.jinit_GameCommandCanvas(commandListener_l, GameInputMappingCanvas_S.jc().NAME, allBinaryGameLayerManager_l.getBackgroundBasicColor(), allBinaryGameLayerManager_l.getForegroundBasicColor())
        Self.jfields_GameInputMappingCanvas()
        Self.logUtil_t.putF(Self.commonStrings_t.START, Self, Self.commonStrings_t.CONSTRUCTOR_t)
        If helpPaintable_l = Null Then
            Throw New Exception.jinit_Exception("Help Paintable Exception")
        End If
        Self.abeClientInformation_GameInputMappingCanvas = abeClientInformation
        Self.helpPaintable_GameInputMappingCanvas = InputMappingHelpPaintable(helpPaintable_l)
        Self.inputMapping_GameInputMappingCanvas = PlatformInputMappingFactory_S.getInstance().getPersistentInputMappingInstance()
        Self.paintable_GameInputMappingCanvas = New ProcessPaintable.jinit_ProcessPaintable()
        Self.colorFillPaintable = ColorFillPaintableFactory_S.getInstance().getInstance(allBinaryGameLayerManager_l.getBackgroundBasicColor(), False)
        Return Self
    End Method
    

    Method close()
        Super.close()
        Self.paintable_GameInputMappingCanvas.process()
        Self.selectedGameKey_GameInputMappingCanvas = Self.NONE_GameInputMappingCanvas
        Self.selectedInput_GameInputMappingCanvas = Self.NONE_GameInputMappingCanvas
        Self.update()
    End Method
    

    Method initCommands(cmdListener:CommandListener)
        Self.removeAllCommands()
        Self.addCommand(GameCommandsFactory_S.getInstance().CLOSE_AND_SHOW_GAME_CANVAS)
        Self.addCommand(GameInputMappingCanvas_S.jc().DEFAULT_)
        Self.addCommand(GameInputMappingInstructionsCanvas_S.jc().DISPLAY)
        Self.setCommandListener(cmdListener)
    End Method
    

    Method keyPressed(keyCode:Int)
        Self.keyPressedByDevice(keyCode, 0)
    End Method
    

    Method keyReleased(keyCode:Int)
        Self.keyReleasedByDevice(keyCode, 0)
    End Method
    

    Method keyRepeated(keyCode:Int)
        Self.keyRepeatedByDevice(keyCode, 0)
    End Method
    

    Method keyPressedByDevice(keyCode:Int, deviceId:Int)
        Self.addGameKey(keyCode, False)
        Super.keyPressedByDevice(keyCode, 0)
    End Method
    

    Method addGameKey(keyCode:Int, repeated:Int)
        Try
            Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append("Raw Device Key Code: ").append(JInteger_S.toHexString(keyCode)).toString(), Self, Self.gameInputStrings_t.ADD_KEY_EVENT)
            Local gameKey_l:GameKey = GameKey(Self.inputToGameKeyMapping_t.getInstanceForCanvas(Self, keyCode))
            Local input_l:Input = Self.inputFactory_GameInputMappingCanvas_t.getInstanceById(keyCode)
            Self.processInputMapping(gameKey_l, input_l)
        Catch e:Exception
            Self.logUtil_t.put("Key Event Error", Self, Self.gameInputStrings_t.ADD_KEY_EVENT, e)
        End Try
    End Method
    

    Method processInputMapping(gameKey_l:GameKey, input_l:Input)
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append("Start Passed GameKey: ")
        stringBuffer.append(Self.stringUtil_t.toString(gameKey_l))
        stringBuffer.append(" Input: ")
        stringBuffer.append(Self.stringUtil_t.toString(input_l))
        Self.logUtil_t.putF(stringBuffer.toString(), Self, Self.commonStrings_t.PROCESS_t)
        If Self.selectedGameKey_GameInputMappingCanvas <> Self.NONE_GameInputMappingCanvas Then
            Self.gameActionCrud(gameKey_l, input_l)
        Else
            Self.setSelectedAction(gameKey_l)
        End If
    End Method
    

    Method setSelectedAction(gameKey_l:GameKey)
        Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append("Selected GameKey: ").append(Self.stringUtil_t.toString(gameKey_l)).toString(), Self, "setSelectedAction")
        Self.selectedGameKey_GameInputMappingCanvas = gameKey_l
        Self.selectedInput_GameInputMappingCanvas = Self.NONE_GameInputMappingCanvas
        Self.helpPaintable_GameInputMappingCanvas.update(Self.selectedGameKey_GameInputMappingCanvas, Self.selectedInput_GameInputMappingCanvas)
        Self.repaintBehavior_t.onChangeRepaint(Self)
    End Method
    

    Method gameActionCrud(gameKey_l:GameKey, input_l:Input)
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append("Start GameKey: ")
        stringBuffer.append(Self.stringUtil_t.toString(Self.selectedGameKey_GameInputMappingCanvas))
        stringBuffer.append(" Input: ")
        stringBuffer.append(Self.stringUtil_t.toString(Self.selectedInput_GameInputMappingCanvas))
        Self.logUtil_t.putF(stringBuffer.toString(), Self, "gameActionCrud")
        If Object(Self.selectedInput_GameInputMappingCanvas) = Object(Self.NONE_GameInputMappingCanvas) Then
            Local list:BasicArrayList = BasicArrayList(Self.inputMapping_GameInputMappingCanvas.getInputMapping().getMappedInput(Self.selectedGameKey_GameInputMappingCanvas))
            Local isInputAlreadyMappedToSelectedAction:Int = list.contains(input_l)
            If isInputAlreadyMappedToSelectedAction Then
                Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append("Already Mapped Input: ").append(Self.stringUtil_t.toString(input_l)).toString(), Self, "gameActionCrud")
                Self.selectedInput_GameInputMappingCanvas = input_l
                Self.helpPaintable_GameInputMappingCanvas.update(Self.selectedGameKey_GameInputMappingCanvas, Self.selectedInput_GameInputMappingCanvas)
                Self.repaintBehavior_t.onChangeRepaint(Self)
            Else
                Self.addNewMapping(gameKey_l, input_l)
            End If
        ElseIf Self.inputMapping_GameInputMappingCanvas.isDelete(input_l) Then
            Self.deleteCurrentMapping()
        Else
            Self.setSelectedAction(gameKey_l)
        End If
    End Method
    

    Method addNewMapping(gameKey_l:GameKey, input_l:Input)
        Local METHOD_NAME:String = "addNewMapping"
        Self.logUtil_t.putF(Self.commonStrings_t.START, Self, METHOD_NAME)
        Local isInputAlreadyMapped:Int = Self.inputMapping_GameInputMappingCanvas.getInputMapping().isMapped(input_l)
        If (Not isInputAlreadyMapped) And (Not Self.inputMapping_GameInputMappingCanvas.isSystemInput(input_l)) Then
            Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
            stringBuffer.append("Add Key Mapping : GameKey: ")
            stringBuffer.append(Self.stringUtil_t.toString(Self.selectedGameKey_GameInputMappingCanvas))
            stringBuffer.append(" Input: ")
            stringBuffer.append(Self.stringUtil_t.toString(Self.selectedInput_GameInputMappingCanvas))
            Self.logUtil_t.putF(stringBuffer.toString(), Self, METHOD_NAME)
            Self.inputMapping_GameInputMappingCanvas.getInputMapping().add(Self.selectedGameKey_GameInputMappingCanvas, input_l)
            Self.selectedInput_GameInputMappingCanvas = input_l
            Self.update()
        Else
            Self.logUtil_t.putF("Unable to add Mapping since one already exists or is MENU, HOME, or BACK key and setting selected action to what it is already mapped to", Self, METHOD_NAME)
            Self.setSelectedAction(gameKey_l)
        End If
    End Method
    

    Method deleteCurrentMapping()
        Local METHOD_NAME:String = "deleteCurrentMapping"
        Local list:BasicArrayList = BasicArrayList(Self.inputMapping_GameInputMappingCanvas.getInputMapping().getMappedInput(Self.selectedGameKey_GameInputMappingCanvas))
        If list.size() > 1 Then
            Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
            stringBuffer.append("Start GameKey: ")
            stringBuffer.append("Remove Key Mapping: GameKey: ")
            stringBuffer.append(Self.stringUtil_t.toString(Self.selectedGameKey_GameInputMappingCanvas))
            stringBuffer.append(" Input: ")
            stringBuffer.append(Self.stringUtil_t.toString(Self.selectedInput_GameInputMappingCanvas))
            Self.logUtil_t.putF(stringBuffer.toString(), Self, METHOD_NAME)
            Self.inputMapping_GameInputMappingCanvas.getInputMapping().remove(Self.selectedGameKey_GameInputMappingCanvas, Self.selectedInput_GameInputMappingCanvas)
            Self.selectedInput_GameInputMappingCanvas = Self.NONE_GameInputMappingCanvas
            Self.update()
        Else
            Self.logUtil_t.putF("Can't Remove Last Key Mapping", Self, METHOD_NAME)
        End If
    End Method
    

    Method setDefault()
        Self.inputMapping_GameInputMappingCanvas.setDefault(Self.abeClientInformation_GameInputMappingCanvas)
        Self.helpPaintable_GameInputMappingCanvas.update(Self.NONE_GameInputMappingCanvas, Self.NONE_GameInputMappingCanvas)
        Self.repaintBehavior_t.onChangeRepaint(Self)
    End Method
    

    Method update()
        Self.inputMapping_GameInputMappingCanvas.update(Self.abeClientInformation_GameInputMappingCanvas)
        Self.helpPaintable_GameInputMappingCanvas.update(Self.selectedGameKey_GameInputMappingCanvas, Self.selectedInput_GameInputMappingCanvas)
        Self.repaintBehavior_t.onChangeRepaint(Self)
    End Method
    

    Method paint(graphics_l:Graphics)
        Self.colorFillPaintable.paint(graphics_l)
        Self.helpPaintable_GameInputMappingCanvas.paint(graphics_l)
        Self.paintable_GameInputMappingCanvas.paint(graphics_l)
        Super.paint(graphics_l)
    End Method
End Type

Type GameInputMappingCanvas_S
    Global jinst:GameInputMappingCanvas_S
    Field NAME:String
    Field DISPLAY:Command
    Field DEFAULT_:Command

    Function jc:GameInputMappingCanvas_S()
        If jinst = Null Then
            jinst = New GameInputMappingCanvas_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NAME = "GameInputMappingCanvas"
        Self.DISPLAY = New Command.jinit_Command("Controls", StringUtil_S.getInstance().EMPTY_STRING, Command_S.jc().SCREEN, 2)
        Self.DEFAULT_ = New Command.jinit_Command("Default", StringUtil_S.getInstance().EMPTY_STRING, Command_S.jc().SCREEN, 2)
    End Method
End Type

