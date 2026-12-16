' Generated Code Do Not Modify
' package org.allbinary.game.configuration.feature
' juses LogUtil TsUtil EnumerationUtil StringMaker Features Feature ChoiceGroup Exception GameFeatureChoiceGroups Enumeration CommonLabels ABHashtable HashtableUtil BasicArrayList

Type GameFeatureUtil Extends JObject
    Field logUtil_t:LogUtil
    Field tsUtil_GameFeatureUtil_t:TsUtil
    Field enumerationUtil_GameFeatureUtil_t:EnumerationUtil
    Field ON_GAME_FEATURE_CHANGE:String
    Field GAME_FEATURE_CHANGED:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GameFeatureUtil()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.tsUtil_GameFeatureUtil_t = TsUtil_S.getInstance()
        Self.enumerationUtil_GameFeatureUtil_t = EnumerationUtil_S.getInstance()
        Self.ON_GAME_FEATURE_CHANGE = "onGameFeatureChange"
        Self.GAME_FEATURE_CHANGED = "Game Feature Changed: "
    End Method

    Method jinit_GameFeatureUtil:GameFeatureUtil()
        Self.jfields_GameFeatureUtil()
        Return Self
    End Method
    

    Method setDefault(choiceGroup_l:ChoiceGroup)
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        Local METHOD_NAME:String = "setDefault"
        Local SELECTED_ARRAY_RETURN:String = "selectedArray_return["
        Local SELECTED_SEP:String = "] = "
        Local selectedArray_return:Int[] = New Int[choiceGroup_l.size()]
        Local total:Int = choiceGroup_l.getSelectedFlags(selectedArray_return)
        stringBuffer.append("Multiple Total Choices: ")
        stringBuffer.appendint(total)
        Self.logUtil_t.putF(stringBuffer.toString(), Self, METHOD_NAME)
        Local features_l:Features = Features_S.getInstance()
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < selectedArray_return.Length
            Local isSelected:Int = selectedArray_return[index]
            stringBuffer.delete_(0, stringBuffer.length())
            stringBuffer.append(SELECTED_ARRAY_RETURN)
            stringBuffer.appendint(index)
            stringBuffer.append(SELECTED_SEP)
            stringBuffer.appendboolean(isSelected)
            Self.logUtil_t.putF(stringBuffer.toString(), Self, METHOD_NAME)
            Local selectedChoiceLabel:String = choiceGroup_l.getString(index)
            Local gameFeature:Feature = Feature_S.getInstance(selectedChoiceLabel)
            If features_l.isDefault(gameFeature) Then
                features_l.add(gameFeature)
                choiceGroup_l.setSelectedIndex(index, True)
            Else
                features_l.remove(gameFeature)
                choiceGroup_l.setSelectedIndex(index, False)
            End If
                index :+ 1
            Wend
        End If
    End Method
    

    Method updateMultiple(choiceGroup_l:ChoiceGroup)
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        Local METHOD_NAME:String = "updateMultiple"
        Local SELECTED_ARRAY_RETURN:String = "selectedArray_return["
        Local SELECTED_SEP:String = "] = "
        Local selectedArray_return:Int[] = New Int[choiceGroup_l.size()]
        Local total:Int = choiceGroup_l.getSelectedFlags(selectedArray_return)
        stringBuffer.append("Multiple Total Choices: ")
        stringBuffer.appendint(total)
        Self.logUtil_t.putF(stringBuffer.toString(), Self, METHOD_NAME)
        Local features_l:Features = Features_S.getInstance()
        If 1 Then
            Local index:Int = 0
            #jl2
            While index < selectedArray_return.Length
            Local isSelected:Int = selectedArray_return[index]
            stringBuffer.delete_(0, stringBuffer.length())
            stringBuffer.append(SELECTED_ARRAY_RETURN)
            stringBuffer.appendint(index)
            stringBuffer.append(SELECTED_SEP)
            stringBuffer.appendboolean(isSelected)
            Self.logUtil_t.putF(stringBuffer.toString(), Self, METHOD_NAME)
            Local selectedChoiceLabel:String = choiceGroup_l.getString(index)
            Local gameFeature:Feature = Feature_S.getInstance(selectedChoiceLabel)
            If (Not isSelected) And features_l.isFeature(gameFeature) Then
                features_l.remove(gameFeature)
            ElseIf isSelected And (Not features_l.isFeature(gameFeature)) Then
                features_l.add(gameFeature)
            End If
                index :+ 1
            Wend
        End If
    End Method
    

    Method updateExclusiveForChoiceGroup(choiceGroup_l:ChoiceGroup)
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        Local METHOD_NAME:String = "updateExclusive"
        Local SELECTED_ARRAY_RETURN:String = "selectedArray_return["
        Local SELECTED_SEP:String = "] = "
        Local selectedArray_return:Int[] = New Int[choiceGroup_l.size()]
        Local total:Int = choiceGroup_l.getSelectedFlags(selectedArray_return)
        stringBuffer.append("Exclusive Total Choices: 1==")
        stringBuffer.appendint(total)
        Self.logUtil_t.putF(stringBuffer.toString(), Self, METHOD_NAME)
        If 1 Then
            Local index:Int = 0
            #jl3
            While index < selectedArray_return.Length
            Local isSelected:Int = selectedArray_return[index]
            stringBuffer.delete_(0, stringBuffer.length())
            stringBuffer.append(SELECTED_ARRAY_RETURN)
            stringBuffer.appendint(index)
            stringBuffer.append(SELECTED_SEP)
            stringBuffer.appendboolean(isSelected)
            Self.logUtil_t.putF(stringBuffer.toString(), Self, METHOD_NAME)
            If isSelected Then
                Local selectedChoiceLabel:String = choiceGroup_l.getString(index)
                Self.updateExclusive(selectedChoiceLabel)
            End If
                index :+ 1
            Wend
        End If
    End Method
    

    Method isExclusive:Int(itemLabel:String)
        Local enumeration_l:Enumeration = Enumeration(GameFeatureChoiceGroups_S.getExclusiveInstance().get().keys())
        Local name:String = ""
        #jl4
        While Self.enumerationUtil_GameFeatureUtil_t.hasMoreElements(enumeration_l)
            name = String(Self.enumerationUtil_GameFeatureUtil_t.nextElement(enumeration_l))
            If Self.tsUtil_GameFeatureUtil_t.compareTo(itemLabel, name) = 0 Then
                Return True
            End If
        Wend
        Return False
    End Method
    

    Method updateExclusive(selectedChoiceLabel:String)
        Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append(CommonLabels_S.getInstance().ITEM_LABEL).append(selectedChoiceLabel).toString(), Self, "updateExclusive")
        Local gameFeature:Feature = Feature_S.getInstance(selectedChoiceLabel)
        Local hashtable:ABHashtable = GameFeatureChoiceGroups_S.getExclusiveInstance().get()
        Local objectArray:Object[] = HashtableUtil_S.getInstance().getKeysAsArray(hashtable)
        Local basicArrayList_l:BasicArrayList
        Local anyType:Object
        Local size:Int = objectArray.Length
        If 1 Then
            Local index:Int = 0
            #jl5
            While index < size
            anyType = objectArray[index]
            basicArrayList_l = BasicArrayList(hashtable.get(anyType))
            Self.updateExclusiveList(gameFeature, basicArrayList_l)
                index :+ 1
            Wend
        End If
    End Method
    

    Method updateExclusiveList(gameFeature:Feature, list:BasicArrayList)
        If list.contains(gameFeature) Then
            Local features_l:Features = Features_S.getInstance()
            Local addIndex:Int = list.indexOf(gameFeature)
            Local size:Int = list.size()
            If 1 Then
                Local index:Int = 0
                #jl6
                While index < size
                If addIndex <> index Then
                    features_l.remove(Feature(list.objectArray[index]))
                Else
                    features_l.add(Feature(list.objectArray[index]))
                End If
                    index :+ 1
                Wend
            End If
        End If
    End Method
End Type

Type GameFeatureUtil_S
    Global jinst:GameFeatureUtil_S
    Field instance:GameFeatureUtil

    Function jc:GameFeatureUtil_S()
        If jinst = Null Then
            jinst = New GameFeatureUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New GameFeatureUtil.jinit_GameFeatureUtil()
    End Method
    

    Function getInstance:GameFeatureUtil()
        Return GameFeatureUtil_S.jc().instance
    End Function
End Type

