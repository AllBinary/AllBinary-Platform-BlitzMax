' Generated Code Do Not Modify
' package org.allbinary.game.configuration
' juses CommandForm MIDPUtil GameFeatureFormUtil GameFeatureChoiceGroups Choice GameFeatureItemStateListener CommandListener BasicColor Exception AbeClientInformationInterface OrientationData ABHashtable BasicArrayList SensorFeatureFactory GameConfigurationTextInput HashtableUtil TextField GameConfigurationSingleton MyCommandsFactory Command StringMaker GameConfiguration GameConfigurationGauge GameFeatureItemCommandListener GameCommandsFactory Item GameConfigurationUtil StdUtil GameConfigurationCentral JInteger GameConfigurationPersistanceSingleton KeyValuePersistance

Type GameOptionsForm Extends CommandForm
    Field meUtil_GameOptionsForm:MIDPUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GameOptionsForm()
        Self.meUtil_GameOptionsForm = MIDPUtil_S.getInstance()
    End Method
    

    Method jinit_GameOptionsForm:GameOptionsForm(commandListener_l:CommandListener, title:String, backgrounBasicColor:BasicColor, foregroundBasicColor:BasicColor)
        Self.jinit_CommandForm(commandListener_l, title, backgrounBasicColor, foregroundBasicColor)
        Self.jfields_GameOptionsForm()
        Self.logUtil_t.putF(Self.commonStrings_t.START, Self, Self.commonStrings_t.CONSTRUCTOR_t)
        Self.addConfiguration()
        Local gameFeatureFormUtil_l:GameFeatureFormUtil = GameFeatureFormUtil_S.getInstance()
        gameFeatureFormUtil_l.addChoiceGroup(Self, GameFeatureChoiceGroups_S.getExclusiveInstance().get(), Choice_S.jc().EXCLUSIVE)
        gameFeatureFormUtil_l.addChoiceGroup(Self, GameFeatureChoiceGroups_S.getMultipleInstance().get(), Choice_S.jc().MULTIPLE)
        Self.initCommands(commandListener_l)
        Self.setItemStateListener(New GameFeatureItemStateListener.jinit_GameFeatureItemStateListener(Self))
        Self.addTextFieldsIfSimulated()
        Return Self
    End Method
    

    Method closeClientInformation(abeClientInformation:AbeClientInformationInterface)
        Super.close()
        Self.save(abeClientInformation)
    End Method
    

    Method addTextFieldsIfSimulated()
        Local key:String = OrientationData_S.getInstance().ORIENTATION_SENSOR_INPUT
        Local hashtable:ABHashtable = GameFeatureChoiceGroups_S.getExclusiveInstance().get()
        If hashtable <> Null Then
            Local listCanBeNull:Object = hashtable.get(key)
            If listCanBeNull <> Null Then
                Local list:BasicArrayList = BasicArrayList(listCanBeNull)
                If list.contains(SensorFeatureFactory_S.getInstance().SIMULATED_ORIENTATION_SENSORS) Then
                    Self.addTextFields()
                End If
            End If
        End If
    End Method
    

    Method addTextFields()
        Local hashtable:ABHashtable = GameConfigurationTextInput_S.getHashtable()
        Local size:Int = hashtable.size()
        Local objectArray:Object[] = HashtableUtil_S.getInstance().getKeysAsArray(hashtable)
        Local gameConfigurationTextInput_l:GameConfigurationTextInput
        Local textField_l:TextField
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            gameConfigurationTextInput_l = GameConfigurationTextInput(hashtable.get(objectArray[index]))
            Local jhaN82998:String = gameConfigurationTextInput_l.getLabel(); textField_l = New TextField.jinit_TextField(jhaN82998, gameConfigurationTextInput_l.getText(), 30, TextField_S.jc().ANY)
            Self.meUtil_GameOptionsForm.appendItem(Self, textField_l)
                index :+ 1
            Wend
        End If
    End Method
    

    Method addConfiguration()
        Local METHOD_NAME:String = "addConfiguration"
        Local NAME:String = "Name: "
        Local list:BasicArrayList = GameConfigurationSingleton_S.getInstance().getOptionsBasicArrayList()
        Local GAUGE_CHANGE:Command = MyCommandsFactory_S.getInstance().GAUGE_CHANGE
        Local stringMaker_l:StringMaker = New StringMaker.jinit_StringMaker()
        Local size:Int = list.size()
        Local gameConfiguration_l:GameConfiguration
        Local gauge:GameConfigurationGauge
        If 1 Then
            Local index:Int = 0
            #jl2
            While index < size
            gameConfiguration_l = GameConfiguration(list.objectArray[index])
            stringMaker_l.delete_(0, stringMaker_l.length())
            Self.logUtil_t.putF(stringMaker_l.append(NAME).append(gameConfiguration_l.toString()).toString(), Self, METHOD_NAME)
            gauge = New GameConfigurationGauge.jinit_GameConfigurationGauge(gameConfiguration_l)
            gauge.setDefaultCommand(GAUGE_CHANGE)
            gauge.setItemCommandListener(New GameFeatureItemCommandListener.jinit_GameFeatureItemCommandListener(Self))
            Self.meUtil_GameOptionsForm.appendItem(Self, gauge)
                index :+ 1
            Wend
        End If
    End Method
    

    Method initCommands(cmdListener:CommandListener)
        Local gameCommandsFactory_l:GameCommandsFactory = GameCommandsFactory_S.getInstance()
        Self.removeAllCommands()
        Self.addCommand(gameCommandsFactory_l.CLOSE_OPTIONS)
        Self.addCommand(gameCommandsFactory_l.DEFAULT_OPTIONS)
        Self.setCommandListener(cmdListener)
    End Method
    

    Method save(abeClientInformation:AbeClientInformationInterface)
        Local size:Int = Self.size()
        Local item_l:Item
        If 1 Then
            Local index:Int = 0
            #jl3
            While index < size
            item_l = Self.get(index)
            If (GameConfigurationGauge(item_l) <> Null) Then
                GameConfigurationUtil_S.getInstance().update(GameConfigurationGauge(item_l))
            ElseIf (TextField(item_l) <> Null) Then
                GameConfigurationTextInput_S.update(TextField(item_l))
            End If
                index :+ 1
            Wend
        End If
        GameConfigurationUtil_S.getInstance().updateCompetitionValue()
        Local hashtable:ABHashtable = StdUtil_S.getInstance().createHashtable()
        Local SCALE_l:GameConfiguration = GameConfigurationCentral_S.getInstance().SCALE
        Local jhaN84713:String = SCALE_l.getName(); hashtable.put(jhaN84713, JInteger_S.toString(SCALE_l.getValue().intValue()))
        Local keyValuePersistance_l:KeyValuePersistance = GameConfigurationPersistanceSingleton_S.getInstance()
        keyValuePersistance_l.clear()
        keyValuePersistance_l.loadAll(abeClientInformation)
        Local list:BasicArrayList = keyValuePersistance_l.getIds()
        keyValuePersistance_l.save(abeClientInformation, hashtable)
        Local size2:Int = list.size()
        Local integer_l:JInteger
        If 1 Then
            Local index:Int = 0
            #jl4
            While index < size2
            integer_l = JInteger(list.objectArray[index])
            keyValuePersistance_l.delete_(abeClientInformation, integer_l.intValue())
                index :+ 1
            Wend
        End If
    End Method
End Type

Type GameOptionsForm_S
    Global jinst:GameOptionsForm_S

    Function jc:GameOptionsForm_S()
        If jinst = Null Then
            jinst = New GameOptionsForm_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

