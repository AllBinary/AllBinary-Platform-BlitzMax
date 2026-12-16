' Generated Code Do Not Modify
' package org.allbinary.game.configuration
' juses LogUtil CommonStrings GameConfigurationSingleton GameConfiguration GameOptionsForm GameConfigurationGauge Exception SmallIntegerSingletonFactory JInteger StringMaker GameConfigurationCentral Item

Type GameConfigurationUtil Extends JObject
    Field logUtil_t:LogUtil
    Field commonStrings_GameConfigurationUtil_t:CommonStrings
    Field GAUGE_UPDATE_GameConfigurationUtil:String
    Field FROM_GameConfigurationUtil:String
    Field TO__GameConfigurationUtil:String
    Field COMPETITION_VALUE_GameConfigurationUtil:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GameConfigurationUtil()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_GameConfigurationUtil_t = CommonStrings_S.getInstance()
        Self.GAUGE_UPDATE_GameConfigurationUtil = "Gauge Update: "
        Self.FROM_GameConfigurationUtil = " from: "
        Self.TO__GameConfigurationUtil = " to: "
        Self.COMPETITION_VALUE_GameConfigurationUtil = 1
    End Method

    Method jinit_GameConfigurationUtil:GameConfigurationUtil()
        Self.jfields_GameConfigurationUtil()
        Return Self
    End Method
    

    Method change(gameOptionsForm_l:GameOptionsForm, gauge:GameConfigurationGauge)
        Self.update(gauge)
        Local gameConfigurationSingleton_l:GameConfigurationSingleton = GameConfigurationSingleton_S.getInstance()
        Local gameConfiguration_l:GameConfiguration = gameConfigurationSingleton_l.getInstanceByName(gauge.getLabel())
        Self.updateChallange(gameOptionsForm_l, gameConfiguration_l)
    End Method
    

    Method update(gauge:GameConfigurationGauge)
        Local gameConfigurationSingleton_l:GameConfigurationSingleton = GameConfigurationSingleton_S.getInstance()
        Local gameConfiguration_l:GameConfiguration = gameConfigurationSingleton_l.getInstanceByName(gauge.getLabel())
        Local smallIntegerSingletonFactory_l:SmallIntegerSingletonFactory = SmallIntegerSingletonFactory_S.getInstance()
        Local value:JInteger = JR.boxInteger(smallIntegerSingletonFactory_l.getAt(gauge.getValue() + gameConfiguration_l.getMinValue().intValue()))
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(Self.GAUGE_UPDATE_GameConfigurationUtil)
        stringBuffer.append(gameConfiguration_l.getName())
        stringBuffer.append(Self.FROM_GameConfigurationUtil)
        stringBuffer.appendint(gameConfiguration_l.getValue().intValue())
        stringBuffer.append(Self.TO__GameConfigurationUtil)
        stringBuffer.appendint(value.intValue())
        Self.logUtil_t.putF(stringBuffer.toString(), Self, Self.commonStrings_GameConfigurationUtil_t.UPDATE)
        gameConfiguration_l.setValue(value)
    End Method
    

    Method setDefault(gauge:GameConfigurationGauge)
        Local gameConfigurationSingleton_l:GameConfigurationSingleton = GameConfigurationSingleton_S.getInstance()
        Local gameConfiguration_l:GameConfiguration = gameConfigurationSingleton_l.getInstanceByName(gauge.getLabel())
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append("Gauge Default: ")
        stringBuffer.append(gameConfiguration_l.getName())
        stringBuffer.append(Self.TO__GameConfigurationUtil)
        stringBuffer.appendint(gameConfiguration_l.getDefaultValue().intValue())
        Self.logUtil_t.putF(stringBuffer.toString(), Self, "setDefault")
        gauge.setValue(gameConfiguration_l.getDefaultValue().intValue() - gameConfiguration_l.getMinValue().intValue())
        gameConfiguration_l.setValue(gameConfiguration_l.getDefaultValue())
    End Method
    

    Method updateChallange(gameOptionsForm_l:GameOptionsForm, gameConfiguration_l:GameConfiguration)
        Local gameConfigurationSingleton_l:GameConfigurationSingleton = GameConfigurationSingleton_S.getInstance()
        Local gameConfigurationCentral_l:GameConfigurationCentral = GameConfigurationCentral_S.getInstance()
        If gameConfiguration_l = gameConfigurationCentral_l.CHALLENGE_LEVEL Then
            Self.logUtil_t.putF(Self.commonStrings_GameConfigurationUtil_t.START, Self, "updateChallange")
            gameConfigurationCentral_l.COLLIDE_DAMAGE.setValue(gameConfiguration_l.getValue())
            gameConfigurationCentral_l.ATTACK_CHALLENGE_LEVEL.setValue(gameConfiguration_l.getValue())
            gameConfigurationCentral_l.DURABILITY_CHALLENGE_LEVEL.setValue(gameConfiguration_l.getValue())
            gameConfigurationCentral_l.SPEED_CHALLENGE_LEVEL.setValue(gameConfiguration_l.getValue())
            Local size:Int = gameOptionsForm_l.size()
            If 1 Then
                Local index:Int = 0
                #jl1
                While index < size
                Local item_l:Item = gameOptionsForm_l.get(index)
                If (GameConfigurationGauge(item_l) <> Null) Then
                    Local gauge:GameConfigurationGauge = GameConfigurationGauge(item_l)
                    Local name:String = item_l.getLabel()
                    Local nextGameConfiguration:GameConfiguration = gameConfigurationSingleton_l.getInstanceByName(name)
                    If nextGameConfiguration = gameConfigurationCentral_l.COLLIDE_DAMAGE Then
                        gauge.setValue(gameConfigurationCentral_l.COLLIDE_DAMAGE.getValue().intValue() - gameConfiguration_l.getMinValue().intValue())
                    ElseIf nextGameConfiguration = gameConfigurationCentral_l.DURABILITY_CHALLENGE_LEVEL Then
                        gauge.setValue(gameConfigurationCentral_l.DURABILITY_CHALLENGE_LEVEL.getValue().intValue() - gameConfiguration_l.getMinValue().intValue())
                    ElseIf nextGameConfiguration = gameConfigurationCentral_l.ATTACK_CHALLENGE_LEVEL Then
                        gauge.setValue(gameConfigurationCentral_l.ATTACK_CHALLENGE_LEVEL.getValue().intValue() - gameConfiguration_l.getMinValue().intValue())
                    ElseIf nextGameConfiguration = gameConfigurationCentral_l.SPEED_CHALLENGE_LEVEL Then
                        gauge.setValue(gameConfigurationCentral_l.SPEED_CHALLENGE_LEVEL.getValue().intValue() - gameConfiguration_l.getMinValue().intValue())
                    End If
                End If
                    index :+ 1
                Wend
            End If
        End If
    End Method
    

    Method updateCompetitionValue()
        Self.logUtil_t.putF(Self.commonStrings_GameConfigurationUtil_t.START, Self, "updateCompetitionValue")
        Local gameConfigurationCentral_l:GameConfigurationCentral = GameConfigurationCentral_S.getInstance()
        Self.COMPETITION_VALUE_GameConfigurationUtil = ((gameConfigurationCentral_l.COLLIDE_DAMAGE.getValue().intValue() + gameConfigurationCentral_l.ATTACK_CHALLENGE_LEVEL.getValue().intValue()) + gameConfigurationCentral_l.DURABILITY_CHALLENGE_LEVEL.getValue().intValue()) + gameConfigurationCentral_l.SPEED_CHALLENGE_LEVEL.getValue().intValue()
        Self.COMPETITION_VALUE_GameConfigurationUtil = (Self.COMPETITION_VALUE_GameConfigurationUtil Sar 2)
    End Method
    

    Method getCompetitionValue:Int()
        Return Self.COMPETITION_VALUE_GameConfigurationUtil
    End Method
End Type

Type GameConfigurationUtil_S
    Global jinst:GameConfigurationUtil_S
    Field instance:GameConfigurationUtil

    Function jc:GameConfigurationUtil_S()
        If jinst = Null Then
            jinst = New GameConfigurationUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New GameConfigurationUtil.jinit_GameConfigurationUtil()
    End Method
    

    Function getInstance:GameConfigurationUtil()
        Return GameConfigurationUtil_S.jc().instance
    End Function
End Type

