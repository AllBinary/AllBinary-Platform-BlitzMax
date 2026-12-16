' Generated Code Do Not Modify
' package org.allbinary.game.displayable.canvas
' juses GameCommandCanvas Command StringUtil DrawStringUtil ColorFillBasePaintable Anchor ColorFillPaintableFactory CommandListener AllBinaryGameLayerManager Exception Graphics

Type GameInputMappingInstructionsCanvas Extends GameCommandCanvas
    Field drawStringUtil_GameInputMappingInstructionsCanvas_t:DrawStringUtil
    Field TITLE:String
    Field instructions_GameInputMappingInstructionsCanvas:String[]
    Field colorFillPaintable_GameInputMappingInstructionsCanvas:ColorFillBasePaintable
    Field anchor_GameInputMappingInstructionsCanvas:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GameInputMappingInstructionsCanvas()
        Self.drawStringUtil_GameInputMappingInstructionsCanvas_t = DrawStringUtil_S.getInstance()
        Self.TITLE = "Input Instructions"
        Self.instructions_GameInputMappingInstructionsCanvas = [String("Add Input Mapping:"), String("1. Select the desired action by generating a currently defined input for a given action."), String("(Example: Press the '1' key to select the Fire action)"), String("2. Make the newly desired input for the selected action."), String("(Example: Press 'f' to add it to the selected action)"), String("Note: If the input is already mapped to another action then it will not be added. You"), String("will need to deleted from the other action before adding it to another."), String("Warning: Not all keys map for a given platform and show as Unknown."), String(StringUtil_S.getInstance().EMPTY_STRING), String("Remove Input Mapping:"), String("1. Select the desired action by generating a currently defined input for a given action."), String("(Example: Press the key '1' to select the Fire action)"), String("2. Select a mapped input for the selected action."), String("(Example: Press the key '1' to select the '1' key input for the selected Fire action)"), String("3. Press the Delete Key.")]
        Self.anchor_GameInputMappingInstructionsCanvas = Anchor_S.jc().TOP_LEFT
    End Method
    

    Method jinit_GameInputMappingInstructionsCanvas:GameInputMappingInstructionsCanvas(commandListener_l:CommandListener, allBinaryGameLayerManager_l:AllBinaryGameLayerManager)
        Self.jinit_GameCommandCanvas(commandListener_l, GameInputMappingInstructionsCanvas_S.jc().NAME, allBinaryGameLayerManager_l.getBackgroundBasicColor(), allBinaryGameLayerManager_l.getForegroundBasicColor())
        Self.jfields_GameInputMappingInstructionsCanvas()
        Self.logUtil_t.putF(Self.commonStrings_t.START, Self, Self.commonStrings_t.CONSTRUCTOR_t)
        Self.colorFillPaintable_GameInputMappingInstructionsCanvas = ColorFillPaintableFactory_S.getInstance().getInstance(allBinaryGameLayerManager_l.getBackgroundBasicColor(), False)
        Return Self
    End Method
    

    Method initCommands(cmdListener:CommandListener)
        Self.removeAllCommands()
        Self.addCommand(GameInputMappingInstructionsCanvas_S.jc().CLOSE)
        Self.setCommandListener(cmdListener)
    End Method
    

    Method paint(graphics_l:Graphics)
        Self.myFontProcessor_t.process(graphics_l)
        Self.colorFillPaintable_GameInputMappingInstructionsCanvas.paint(graphics_l)
        Local halfWidth:Int = Self.displayInfo.getLastHalfWidth()
        Local beginWidth:Int = (graphics_l.getFont().stringWidth(Self.TITLE) Sar 1)
        graphics_l.setColor(Self.foregroundColor)
        graphics_l.drawString(Self.TITLE, halfWidth - beginWidth, Self.fontHeight, Self.anchor_GameInputMappingInstructionsCanvas)
        Self.drawStringUtil_GameInputMappingInstructionsCanvas_t.drawCenterStrings(graphics_l, Self.instructions_GameInputMappingInstructionsCanvas, Self.displayInfo.getLastWidth(), Self.fontHeight, halfWidth, 3 * Self.fontHeight)
        Super.paint(graphics_l)
    End Method
End Type

Type GameInputMappingInstructionsCanvas_S
    Global jinst:GameInputMappingInstructionsCanvas_S
    Field DISPLAY:Command
    Field CLOSE:Command
    Field NAME:String

    Function jc:GameInputMappingInstructionsCanvas_S()
        If jinst = Null Then
            jinst = New GameInputMappingInstructionsCanvas_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.DISPLAY = New Command.jinit_Command("Help", StringUtil_S.getInstance().EMPTY_STRING, Command_S.jc().SCREEN, 1)
        Self.CLOSE = New Command.jinit_Command("Close", StringUtil_S.getInstance().EMPTY_STRING, Command_S.jc().SCREEN, 1)
        Self.NAME = "GameInputMappingInstructionsCanvas"
    End Method
End Type

