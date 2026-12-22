' Generated Code Do Not Modify
' package org.allbinary.game.configuration
' juses CommandForm MIDPUtil CommandListener BasicColor Exception GameCommandsFactory GamePersistanceSingleton BasicArrayList StringItem StringUtil Item Choice ChoiceGroup NullImage StringMaker JInteger

Type LoadGameForm Extends CommandForm
    Field meUtil_LoadGameForm:MIDPUtil
    Field areChoices_LoadGameForm:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_LoadGameForm()
        Self.meUtil_LoadGameForm = MIDPUtil_S.getInstance()
    End Method
    

    Method jinit_LoadGameForm:LoadGameForm(commandListener_l:CommandListener, title:String, backgrounBasicColor:BasicColor, foregroundBasicColor:BasicColor)
        Self.jinit_CommandForm(commandListener_l, title, backgrounBasicColor, foregroundBasicColor)
        Self.jfields_LoadGameForm()
        Self.logUtil_t.putF(Self.commonStrings_t.START, Self, Self.commonStrings_t.CONSTRUCTOR_t)
        Self.update()
        Self.initCommands(commandListener_l)
        Return Self
    End Method
    

    Method initCommands(cmdListener:CommandListener)
        Local gameCommandsFactory_l:GameCommandsFactory = GameCommandsFactory_S.getInstance()
        Self.removeAllCommands()
        Self.addCommand(gameCommandsFactory_l.LOAD_FILE)
        Self.addCommand(gameCommandsFactory_l.DELETE_FILE)
        Self.addCommand(gameCommandsFactory_l.CLOSE_AND_SHOW_GAME_CANVAS)
        Self.setCommandListener(cmdListener)
    End Method
    

    Method update()
        Local list:BasicArrayList = GamePersistanceSingleton_S.getInstance().getIds()
        Self.deleteAll()
        If list.size() > 0 Then
            Self.add(list, "Select A Saved Game", Choice_S.jc().EXCLUSIVE)
            Self.areChoices_LoadGameForm = True
        Else
            Self.meUtil_LoadGameForm.appendItem(Self, New StringItem.jinit_StringItem("No Saved Games", StringUtil_S.getInstance().EMPTY_STRING, Item_S.jc().PLAIN))
            Self.areChoices_LoadGameForm = False
        End If
        Super.update()
    End Method
    

    Method add(list:BasicArrayList, name:String, option:Int)
        Local choiceGroup_l:ChoiceGroup = Self.getChoiceGroup(list, name, option)
        If list.size() > 0 Then
            choiceGroup_l.setSelectedIndex(0, True)
        End If
        Self.meUtil_LoadGameForm.appendItem(Self, choiceGroup_l)
    End Method
    

    Method getChoiceGroup:ChoiceGroup(list:BasicArrayList, name:String, option:Int)
        Local METHOD_NAME:String = "getChoiceGroup"
        Local ADDING_CHOICE:String = "Adding Choice: "
        Local choiceGroup_l:ChoiceGroup = New ChoiceGroup.jinit_ChoiceGroup(name, option, StringUtil_S.getInstance().getArrayInstance(), NullImage_S.jc().NULL_IMAGE_ARRAY)
        Local size:Int = list.size()
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            Local anyType:Object = list.objectArray[index]
            Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append(ADDING_CHOICE).append(anyType.toString()).toString(), Self, METHOD_NAME)
            choiceGroup_l.append(anyType.toString(), NullImage_S.jc().NULL_IMAGE)
                index :+ 1
            Wend
        End If
        Return choiceGroup_l
    End Method
    

    Method getSelectedId:Int()
        If Self.areChoices_LoadGameForm Then
            Local choiceGroup_l:ChoiceGroup = jcast_LoadGameForm_choicegroup(Self.get(0))
            Return choiceGroup_l.getSelectedIndex()
        Else
            Return -1
        End If
        Return 0
    End Method
    

    Method getSelectedText:Int()
        If Self.areChoices_LoadGameForm Then
            Local choiceGroup_l:ChoiceGroup = jcast_LoadGameForm_choicegroup(Self.get(0))
            Local value:Int = JInteger_S.valueOf(choiceGroup_l.getString(choiceGroup_l.getSelectedIndex())).intValue()
            Return value
        Else
            Return -1
        End If
        Return 0
    End Method
End Type

Type LoadGameForm_S
    Global jinst:LoadGameForm_S

    Function jc:LoadGameForm_S()
        If jinst = Null Then
            jinst = New LoadGameForm_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

Function jcast_LoadGameForm_choicegroup:ChoiceGroup(o:Object)
    Return ChoiceGroup(o)
End Function

