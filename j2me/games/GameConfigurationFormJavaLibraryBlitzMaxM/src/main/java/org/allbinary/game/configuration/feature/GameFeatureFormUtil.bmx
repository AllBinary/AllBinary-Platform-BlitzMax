' Generated Code Do Not Modify
' package org.allbinary.game.configuration.feature
' juses LogUtil MIDPUtil StringMaker ChoiceGroup StringUtil NullImage BasicArrayList Features Feature ABHashtable HashtableUtil CommandForm Item GameConfigurationGauge GameFeatureUtil GameConfigurationUtil Exception

Type GameFeatureFormUtil Extends JObject
    Field logUtil_t:LogUtil
    Field meUtil_GameFeatureFormUtil:MIDPUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GameFeatureFormUtil()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.meUtil_GameFeatureFormUtil = MIDPUtil_S.getInstance()
    End Method

    Method jinit_GameFeatureFormUtil:GameFeatureFormUtil()
        Self.jfields_GameFeatureFormUtil()
        Return Self
    End Method
    

    Method getChoiceGroup:ChoiceGroup(hashtable:ABHashtable, name:String, option:Int)
        Local stringMaker_l:StringMaker = New StringMaker.jinit_StringMaker()
        Local choiceGroup_l:ChoiceGroup = New ChoiceGroup.jinit_ChoiceGroup(name, option, StringUtil_S.getInstance().getArrayInstance(), NullImage_S.jc().NULL_IMAGE_ARRAY)
        Local list:BasicArrayList = BasicArrayList(hashtable.get(name))
        Local features_l:Features = Features_S.getInstance()
        Local ADD_CHOICE:String = ": Adding Choice: "
        Local GET_CHOICE_GROUP:String = "getChoiceGroup"
        Local size:Int = list.size()
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            Local gameFeature:Feature = Feature(list.objectArray[index])
            stringMaker_l.delete_(0, stringMaker_l.length())
            Self.logUtil_t.putF(stringMaker_l.append(name).append(ADD_CHOICE).append(gameFeature.toString()).toString(), Self, GET_CHOICE_GROUP)
            choiceGroup_l.append(gameFeature.toString(), NullImage_S.jc().NULL_IMAGE)
            If features_l.isFeature(gameFeature) Then
                choiceGroup_l.setSelectedIndex(index, True)
            End If
                index :+ 1
            Wend
        End If
        Return choiceGroup_l
    End Method
    

    Method addChoiceGroup(form:CommandForm, hashtable:ABHashtable, option:Int)
        Local stringMaker_l:StringMaker = New StringMaker.jinit_StringMaker()
        Local ADDING_CHOICE_GROUP:String = "Adding Choice Group: "
        Local ADD_CHOICE_GROUP:String = "addChoiceGroup"
        Local size:Int = hashtable.size()
        Local objectArray:Object[] = HashtableUtil_S.getInstance().getKeysAsArray(hashtable)
        Local name:String = ""
        If 1 Then
            Local index:Int = 0
            #jl2
            While index < size
            name = String(objectArray[index])
            stringMaker_l.delete_(0, stringMaker_l.length())
            Self.logUtil_t.putF(stringMaker_l.append(ADDING_CHOICE_GROUP).append(name).toString(), Self, ADD_CHOICE_GROUP)
            Self.meUtil_GameFeatureFormUtil.appendItem(form, Self.getChoiceGroup(hashtable, name, option))
                index :+ 1
            Wend
        End If
    End Method
    

    Method setDefault(form:CommandForm)
        Local size:Int = form.size()
        If 1 Then
            Local index:Int = 0
            #jl3
            While index < size
            Local item_l:Item = form.get(index)
            If (GameConfigurationGauge(item_l) <> Null) Then
                GameConfigurationUtil_S.getInstance().setDefault(GameConfigurationGauge(item_l))
            ElseIf (jcast_GameFeatureFormUtil_choicegroup(item_l) <> Null) Then
                GameFeatureUtil_S.getInstance().setDefault(jcast_GameFeatureFormUtil_choicegroup(item_l))
            End If
                index :+ 1
            Wend
        End If
    End Method
End Type

Type GameFeatureFormUtil_S
    Global jinst:GameFeatureFormUtil_S
    Field instance:GameFeatureFormUtil

    Function jc:GameFeatureFormUtil_S()
        If jinst = Null Then
            jinst = New GameFeatureFormUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New GameFeatureFormUtil.jinit_GameFeatureFormUtil()
    End Method
    

    Function getInstance:GameFeatureFormUtil()
        Return GameFeatureFormUtil_S.jc().instance
    End Function
End Type

Function jcast_GameFeatureFormUtil_choicegroup:ChoiceGroup(o:Object)
    Return ChoiceGroup(o)
End Function

