' Generated Code Do Not Modify
' package org.allbinary.game.configuration.feature
' juses ItemStateListener LogUtil BasicArrayListD BasicArrayList GameOptionsForm GameFeatureFactory GameFeature StringMaker CommonLabels GameConfigurationGauge ChoiceGroup GameFeatureUtil GameConfigurationUtil CommonStrings Exception Item

Type GameFeatureItemStateListener Extends JObject Implements ItemStateListener
    Field logUtil_t:LogUtil
    Field gameOptionsForm_GameFeatureItemStateListener_t:GameOptionsForm

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GameFeatureItemStateListener()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_GameFeatureItemStateListener:GameFeatureItemStateListener(gameOptionsForm_l:GameOptionsForm)
        Self.jfields_GameFeatureItemStateListener()
        Self.gameOptionsForm_GameFeatureItemStateListener_t = gameOptionsForm_l
        Local gameFeatureFactory_l:GameFeatureFactory = GameFeatureFactory_S.getInstance()
        GameFeatureItemStateListener_S.add(gameFeatureFactory_l.ARTIFICIAL_INTELLEGENCE_PROCESSOR)
        GameFeatureItemStateListener_S.add(gameFeatureFactory_l.COLLIDABLE_INTERFACE_LAYER_PROCESSOR)
        GameFeatureItemStateListener_S.add(gameFeatureFactory_l.DAMAGE_FLOATERS)
        GameFeatureItemStateListener_S.add(gameFeatureFactory_l.DROPPED_ITEMS)
        GameFeatureItemStateListener_S.add(gameFeatureFactory_l.GAME_INPUT_LAYER_PROCESSOR)
        GameFeatureItemStateListener_S.add(gameFeatureFactory_l.HEALTH_BARS)
        GameFeatureItemStateListener_S.add(gameFeatureFactory_l.SOUND)
        GameFeatureItemStateListener_S.add(gameFeatureFactory_l.TICKABLE_LAYER_PROCESSOR)
        Return Self
    End Method
    

    Method itemStateChanged(item_l:Item)
        Try
            Local itemLabel:String = item_l.getLabel()
            Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append(CommonLabels_S.getInstance().ITEM_LABEL).append(itemLabel).toString(), Self, "itemStateChanged")
            If (GameConfigurationGauge(item_l) <> Null) Then
                GameConfigurationUtil_S.getInstance().change(Self.gameOptionsForm_GameFeatureItemStateListener_t, GameConfigurationGauge(item_l))
            ElseIf (jcast_GameFeatureItemStateListener_choicegroup(item_l) <> Null) Then
                Local gameFeatureUtil_l:GameFeatureUtil = GameFeatureUtil_S.getInstance()
                If gameFeatureUtil_l.isExclusive(itemLabel) Then
                    gameFeatureUtil_l.updateExclusiveForChoiceGroup(jcast_GameFeatureItemStateListener_choicegroup(item_l))
                Else
                    gameFeatureUtil_l.updateMultiple(jcast_GameFeatureItemStateListener_choicegroup(item_l))
                End If
            End If
        Catch e:Exception
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            Self.logUtil_t.put(commonStrings_l.EXCEPTION_t, Self, "itemStateChanged", e)
        End Try
    End Method
End Type

Type GameFeatureItemStateListener_S
    Global jinst:GameFeatureItemStateListener_S
    Field toggleList:BasicArrayList

    Function jc:GameFeatureItemStateListener_S()
        If jinst = Null Then
            jinst = New GameFeatureItemStateListener_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.toggleList = New BasicArrayListD.jinit_BasicArrayListD()
    End Method
    

    Function add(gameFeature_l:GameFeature)
        If (Not GameFeatureItemStateListener_S.jc().toggleList.contains(gameFeature_l)) Then
            GameFeatureItemStateListener_S.jc().toggleList.add(gameFeature_l)
        End If
    End Function
End Type

Function jcast_GameFeatureItemStateListener_choicegroup:ChoiceGroup(o:Object)
    Return ChoiceGroup(o)
End Function

