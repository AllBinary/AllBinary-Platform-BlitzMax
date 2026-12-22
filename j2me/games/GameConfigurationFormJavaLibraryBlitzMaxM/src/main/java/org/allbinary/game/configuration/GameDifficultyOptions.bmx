' Generated Code Do Not Modify
' package org.allbinary.game.configuration
' juses CommandForm MIDPUtil BasicArrayList GameDifficultyFactory CommandListener BasicColor Exception GameCommandsFactory Choice ChoiceGroup StringUtil NullImage StringMaker JInteger

Type GameDifficultyOptions Extends CommandForm
    Field meUtil_GameDifficultyOptions:MIDPUtil
    Field list_GameDifficultyOptions_t:BasicArrayList

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GameDifficultyOptions()
        Self.meUtil_GameDifficultyOptions = MIDPUtil_S.getInstance()
    End Method
    

    Method jinit_GameDifficultyOptions:GameDifficultyOptions(commandListener_l:CommandListener, title:String, list:BasicArrayList, backgrounBasicColor:BasicColor, foregroundBasicColor:BasicColor)
        Self.jinit_CommandForm(commandListener_l, title, backgrounBasicColor, foregroundBasicColor)
        Self.jfields_GameDifficultyOptions()
        Self.logUtil_t.putF(Self.commonStrings_t.START, Self, Self.commonStrings_t.CONSTRUCTOR_t)
        Self.list_GameDifficultyOptions_t = list
        Self.update()
        Self.initCommands(commandListener_l)
        Local gameDifficultyFactory_l:GameDifficultyFactory = GameDifficultyFactory_S.getInstance()
        Self.setSelectedId(gameDifficultyFactory_l.getLevel())
        Return Self
    End Method
    

    Method open()
        Super.open()
    End Method
    

    Method close()
        Super.close()
        Self.save()
    End Method
    

    Method save()
        Local gameDifficultyFactory_l:GameDifficultyFactory = GameDifficultyFactory_S.getInstance()
        gameDifficultyFactory_l.setLevel(Self.getSelectedId())
    End Method
    

    Method initCommands(cmdListener:CommandListener)
        Local gameCommandsFactory_l:GameCommandsFactory = GameCommandsFactory_S.getInstance()
        Self.removeAllCommands()
        Self.addCommand(gameCommandsFactory_l.CLOSE_AND_SHOW_GAME_CANVAS)
        Self.setCommandListener(cmdListener)
    End Method
    

    Method update()
        Self.deleteAll()
        Self.add(Self.list_GameDifficultyOptions_t, "Difficulty", Choice_S.jc().EXCLUSIVE)
        Super.update()
    End Method
    

    Method add(list:BasicArrayList, name:String, option:Int)
        Local choiceGroup_l:ChoiceGroup = Self.getChoiceGroup(list, name, option)
        If list.size() > 0 Then
            choiceGroup_l.setSelectedIndex(0, True)
        End If
        Self.meUtil_GameDifficultyOptions.appendItem(Self, choiceGroup_l)
    End Method
    

    Method getChoiceGroup:ChoiceGroup(list:BasicArrayList, name_u:String, option:Int)
        Local METHOD_NAME:String = "addChoiceGroup"
        Local NAME_uNAME:String = "Adding Choice: "
        Local choiceGroup_l:ChoiceGroup = New ChoiceGroup.jinit_ChoiceGroup(name_u, option, StringUtil_S.getInstance().getArrayInstance(), NullImage_S.jc().NULL_IMAGE_ARRAY)
        Local size:Int = list.size()
        Local anyType:Object
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            anyType = list.objectArray[index]
            Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append(NAME_uNAME).append(anyType.toString()).toString(), Self, METHOD_NAME)
            choiceGroup_l.append(anyType.toString(), NullImage_S.jc().NULL_IMAGE)
                index :+ 1
            Wend
        End If
        Return choiceGroup_l
    End Method
    

    Method setSelectedId(id:Int)
        Local choiceGroup_l:ChoiceGroup = jcast_GameDifficultyOptions_choicegroup(Self.get(0))
        choiceGroup_l.setSelectedIndex(id, True)
    End Method
    

    Method getSelectedId:Int()
        Local choiceGroup_l:ChoiceGroup = jcast_GameDifficultyOptions_choicegroup(Self.get(0))
        Return choiceGroup_l.getSelectedIndex()
    End Method
    

    Method getSelectedText:Int()
        Local choiceGroup_l:ChoiceGroup = jcast_GameDifficultyOptions_choicegroup(Self.get(0))
        Local value:Int = JInteger_S.valueOf(choiceGroup_l.getString(choiceGroup_l.getSelectedIndex())).intValue()
        Return value
    End Method
End Type

Type GameDifficultyOptions_S
    Global jinst:GameDifficultyOptions_S

    Function jc:GameDifficultyOptions_S()
        If jinst = Null Then
            jinst = New GameDifficultyOptions_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

Function jcast_GameDifficultyOptions_choicegroup:ChoiceGroup(o:Object)
    Return ChoiceGroup(o)
End Function

