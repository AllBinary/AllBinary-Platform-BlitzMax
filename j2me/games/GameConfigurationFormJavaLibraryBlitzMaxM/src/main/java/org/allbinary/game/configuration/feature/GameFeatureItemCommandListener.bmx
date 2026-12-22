' Generated Code Do Not Modify
' package org.allbinary.game.configuration.feature
' juses ItemCommandListener LogUtil GameOptionsForm StringMaker CommonLabels MidletStrings GameConfigurationGauge GameConfigurationUtil CommonStrings Exception Command Item

Type GameFeatureItemCommandListener Extends JObject Implements ItemCommandListener
    Field logUtil_t:LogUtil
    Field gameOptionsForm_GameFeatureItemCommandListener_t:GameOptionsForm

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GameFeatureItemCommandListener()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_GameFeatureItemCommandListener:GameFeatureItemCommandListener(gameOptionsForm_l:GameOptionsForm)
        Self.jfields_GameFeatureItemCommandListener()
        Self.gameOptionsForm_GameFeatureItemCommandListener_t = gameOptionsForm_l
        Return Self
    End Method
    

    Method commandAction(command_l:Command, item_l:Item)
        Try
            Local itemLabel:String = item_l.getLabel()
            Local jhaN77865:String = New StringMaker.jinit_StringMaker().append(CommonLabels_S.getInstance().ITEM_LABEL).append(itemLabel).toString(); Self.logUtil_t.putF(jhaN77865, Self, MidletStrings_S.getInstance().COMMAND_ACTION)
            If (GameConfigurationGauge(item_l) <> Null) Then
                GameConfigurationUtil_S.getInstance().change(Self.gameOptionsForm_GameFeatureItemCommandListener_t, GameConfigurationGauge(item_l))
            End If
        Catch e:Exception
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            Self.logUtil_t.put(commonStrings_l.EXCEPTION_t, Self, MidletStrings_S.getInstance().COMMAND_ACTION, e)
        End Try
    End Method
End Type

Type GameFeatureItemCommandListener_S
    Global jinst:GameFeatureItemCommandListener_S

    Function jc:GameFeatureItemCommandListener_S()
        If jinst = Null Then
            jinst = New GameFeatureItemCommandListener_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

