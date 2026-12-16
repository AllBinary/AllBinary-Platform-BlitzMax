' Generated Code Do Not Modify
' package org.allbinary.game.configuration
' juses CommandForm Command StringUtil GameFeatureFormUtil InGameFeatureChoiceGroups Choice CommandListener BasicColor Exception GameCommandsFactory

Type InGameOptionsForm Extends CommandForm
    

    Method jinit_InGameOptionsForm:InGameOptionsForm(commandListener_l:CommandListener, title:String, backgrounBasicColor:BasicColor, foregroundBasicColor:BasicColor)
        Self.jinit_CommandForm(commandListener_l, title, backgrounBasicColor, foregroundBasicColor)
        Self.logUtil_t.putF(Self.commonStrings_t.START, Self, Self.commonStrings_t.CONSTRUCTOR_t)
        Local gameFeatureFormUtil_l:GameFeatureFormUtil = GameFeatureFormUtil_S.getInstance()
        gameFeatureFormUtil_l.addChoiceGroup(Self, InGameFeatureChoiceGroups_S.getExclusiveInstance().get(), Choice_S.jc().EXCLUSIVE)
        gameFeatureFormUtil_l.addChoiceGroup(Self, InGameFeatureChoiceGroups_S.getMultipleInstance().get(), Choice_S.jc().MULTIPLE)
        Self.initCommands(commandListener_l)
        Return Self
    End Method
    

    Method initCommands(cmdListener:CommandListener)
        Self.removeAllCommands()
        Self.addCommand(GameCommandsFactory_S.getInstance().CLOSE_AND_SHOW_GAME_CANVAS)
        Self.addCommand(InGameOptionsForm_S.jc().DEFAULT_)
        Self.setCommandListener(cmdListener)
    End Method
End Type

Type InGameOptionsForm_S
    Global jinst:InGameOptionsForm_S
    Field DISPLAY:Command
    Field SAVE:Command
    Field DEFAULT_:Command

    Function jc:InGameOptionsForm_S()
        If jinst = Null Then
            jinst = New InGameOptionsForm_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.DISPLAY = New Command.jinit_Command("Options In Game", StringUtil_S.getInstance().EMPTY_STRING, Command_S.jc().SCREEN, 1)
        Self.SAVE = New Command.jinit_Command("Save", StringUtil_S.getInstance().EMPTY_STRING, Command_S.jc().SCREEN, 1)
        Self.DEFAULT_ = New Command.jinit_Command("Default", StringUtil_S.getInstance().EMPTY_STRING, Command_S.jc().SCREEN, 1)
    End Method
End Type

