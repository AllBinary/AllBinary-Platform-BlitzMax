' Generated Code Do Not Modify
' package org.allbinary.game.score.displayable
' juses CustomTextBox VirtualKeyboardEventHandler HighScoreUtil SimpleTextPaintable BasicColorFactory Paintable NullPaintable TextField Font OperatingSystemFactory GenericOperatingSystem InApplicationPurchaseFactory HighScoresFactoryInterface HighScoresHelperBaseInterface AbeClientInformationInterface GameInfo CommandListener HighScore BasicColor Exception PostGameCommandFactory Graphics

Type HighScoreTextBox Extends CustomTextBox
    Field virtualKeyboardEventHandler_HighScoreTextBox_t:VirtualKeyboardEventHandler
    Field highScoreUtil_HighScoreTextBox_t:HighScoreUtil
    Field pleaseWait_HighScoreTextBox:Paintable
    Field paintable_HighScoreTextBox_t:Paintable
    Field submitted:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_HighScoreTextBox()
        Self.virtualKeyboardEventHandler_HighScoreTextBox_t = VirtualKeyboardEventHandler_S.getInstance()
        Self.pleaseWait_HighScoreTextBox = New SimpleTextPaintable.jinit_SimpleTextPaintable(Self.commonStrings_t.PLEASE_WAIT, BasicColorFactory_S.getInstance().WHITE)
        Self.paintable_HighScoreTextBox_t = NullPaintable_S.getInstance()
        Self.submitted = False
    End Method
    

    Method jinit_HighScoreTextBox:HighScoreTextBox(highScoresFactoryInterface_l:HighScoresFactoryInterface, highScoresHelper:HighScoresHelperBaseInterface, abeClientInformation:AbeClientInformationInterface, gameInfo_l:GameInfo, cmdListener:CommandListener, name:String, highScore_l:HighScore, backgrounBasicColor:BasicColor, foregroundBasicColor:BasicColor)
        Self.jinit_CustomTextBox(cmdListener, "New High Score Enter Name:", name, 12, TextField_S.jc().ANY, Font_S.getDefaultFont(), backgrounBasicColor, foregroundBasicColor)
        Self.jfields_HighScoreTextBox()
        Self.highScoreUtil_HighScoreTextBox_t = New HighScoreUtil.jinit_HighScoreUtil(highScoresFactoryInterface_l, highScoresHelper, abeClientInformation, gameInfo_l, cmdListener, name, highScore_l)
        Local operatingSystemInterface:GenericOperatingSystem = OperatingSystemFactory_S.getInstance().getOperatingSystemInstance()
        If operatingSystemInterface.isOverScan() Then
            Local username:String = InApplicationPurchaseFactory_S.getInstance().getUserName()
            Self.getTextFieldItem().setString(username)
        End If
        Return Self
    End Method
    

    Method initCommands(cmdListener:CommandListener)
        Self.removeAllCommands()
        PostGameCommandFactory_S.getInstance().addCommands(Self)
        Self.addCommand(HighScoreUtil_S.jc().SUBMIT_TEXTBOX_COMMAND)
        Self.setCommandListener(cmdListener)
    End Method
    

    Method open()
        Self.virtualKeyboardEventHandler_HighScoreTextBox_t.open()
        Self.paintable_HighScoreTextBox_t = NullPaintable_S.getInstance()
        Super.open()
    End Method
    

    Method close()
        Self.virtualKeyboardEventHandler_HighScoreTextBox_t.close()
        Self.paintable_HighScoreTextBox_t = Self.pleaseWait_HighScoreTextBox
        Self.repaintBehavior_t.onChangeRepaint(Self)
        Super.close()
        Self.removeCommand(HighScoreUtil_S.jc().SUBMIT_TEXTBOX_COMMAND)
        Self.update()
        If Self.submitted Then
            Self.highScoreUtil_HighScoreTextBox_t.saveHighScore()
        Else
        End If
        Self.paintable_HighScoreTextBox_t = NullPaintable_S.getInstance()
        Self.repaintBehavior_t.onChangeRepaint(Self)
    End Method
    

    Method update()
        Local name:String = Self.getTextFieldItem().getString()
        Self.highScoreUtil_HighScoreTextBox_t.update(name)
        Super.update()
    End Method
    

    Method paint(graphics_l:Graphics)
        Super.paint(graphics_l)
        Self.paintable_HighScoreTextBox_t.paint(graphics_l)
    End Method
    

    Method saveHighScore()
        Self.highScoreUtil_HighScoreTextBox_t.saveHighScore()
    End Method
    

    Method submit()
        Self.highScoreUtil_HighScoreTextBox_t.submit(Self)
    End Method
End Type

Type HighScoreTextBox_S
    Global jinst:HighScoreTextBox_S

    Function jc:HighScoreTextBox_S()
        If jinst = Null Then
            jinst = New HighScoreTextBox_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

