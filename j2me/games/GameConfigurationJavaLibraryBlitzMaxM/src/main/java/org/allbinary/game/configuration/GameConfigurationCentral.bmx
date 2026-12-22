' Generated Code Do Not Modify
' package org.allbinary.game.configuration
' juses NullUtil LogUtil GameConfiguration SmallIntegerSingletonFactory CommonStrings GameConfigurationPersistanceSingleton KeyValuePersistance BasicArrayList ABHashtable JInteger Exception AbeClientInformationInterface StringMaker CommonSeps

Type GameConfigurationCentral Extends JObject
    Field logUtil_t:LogUtil
    Field SCALE:GameConfiguration
    Field ORIENTATION:GameConfiguration
    Field SENSOR_UPDATE_RATE:GameConfiguration
    Field VIBRATION:GameConfiguration
    Field CHALLENGE_LEVEL:GameConfiguration
    Field COLLIDE_DAMAGE:GameConfiguration
    Field DURABILITY_CHALLENGE_LEVEL:GameConfiguration
    Field SPEED_CHALLENGE_LEVEL:GameConfiguration
    Field ATTACK_CHALLENGE_LEVEL:GameConfiguration
    Field CONTROL_LEVEL:GameConfiguration
    Field PLAYER_INPUT_WAIT:GameConfiguration
    Field SPEED:GameConfiguration
    Field SOUND_VOLUME:GameConfiguration
    Field MAX_GAME_OBJECTS:GameConfiguration
    Field MAX_LAYERS:GameConfiguration
    Field gameControlFidelity_GameConfigurationCentral:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GameConfigurationCentral()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.gameControlFidelity_GameConfigurationCentral = 36
    End Method
    

    Method jinit_GameConfigurationCentral:GameConfigurationCentral()
        Self.jfields_GameConfigurationCentral()
        Local smallIntegerSingletonFactory_l:SmallIntegerSingletonFactory = SmallIntegerSingletonFactory_S.getInstance()
        Local jhaN70713:JInteger = smallIntegerSingletonFactory_l.getAt(2); Local jhaN70736:JInteger = smallIntegerSingletonFactory_l.getAt(2); Self.SCALE = New GameConfiguration.jinit_GameConfiguration("Scale", jhaN70713, jhaN70736, smallIntegerSingletonFactory_l.getAt(3))
        Local jhaN70821:JInteger = smallIntegerSingletonFactory_l.getAt(0); Local jhaN70844:JInteger = smallIntegerSingletonFactory_l.getAt(0); Self.ORIENTATION = New GameConfiguration.jinit_GameConfiguration("Orientation", jhaN70821, jhaN70844, smallIntegerSingletonFactory_l.getAt(8))
        Local jhaN70929:JInteger = smallIntegerSingletonFactory_l.getAt(0); Local jhaN70952:JInteger = smallIntegerSingletonFactory_l.getAt(0); Self.SENSOR_UPDATE_RATE = New GameConfiguration.jinit_GameConfiguration("Sensor Update Rate", jhaN70929, jhaN70952, smallIntegerSingletonFactory_l.getAt(3))
        Local jhaN71037:JInteger = smallIntegerSingletonFactory_l.getAt(0); Local jhaN71060:JInteger = smallIntegerSingletonFactory_l.getAt(0); Self.VIBRATION = New GameConfiguration.jinit_GameConfiguration("Vibration", jhaN71037, jhaN71060, smallIntegerSingletonFactory_l.getAt(3))
        Local jhaN71145:JInteger = smallIntegerSingletonFactory_l.getAt(3); Local jhaN71168:JInteger = smallIntegerSingletonFactory_l.getAt(1); Self.CHALLENGE_LEVEL = New GameConfiguration.jinit_GameConfiguration("Global Challenge Level", jhaN71145, jhaN71168, smallIntegerSingletonFactory_l.getAt(10))
        Local jhaN71253:JInteger = smallIntegerSingletonFactory_l.getAt(3); Local jhaN71276:JInteger = smallIntegerSingletonFactory_l.getAt(1); Self.COLLIDE_DAMAGE = New GameConfiguration.jinit_GameConfiguration("Collide Damage Challenge Level", jhaN71253, jhaN71276, smallIntegerSingletonFactory_l.getAt(10))
        Local jhaN71361:JInteger = smallIntegerSingletonFactory_l.getAt(3); Local jhaN71384:JInteger = smallIntegerSingletonFactory_l.getAt(1); Self.DURABILITY_CHALLENGE_LEVEL = New GameConfiguration.jinit_GameConfiguration("Enemy Durability Challenge Level", jhaN71361, jhaN71384, smallIntegerSingletonFactory_l.getAt(10))
        Local jhaN71469:JInteger = smallIntegerSingletonFactory_l.getAt(3); Local jhaN71492:JInteger = smallIntegerSingletonFactory_l.getAt(1); Self.SPEED_CHALLENGE_LEVEL = New GameConfiguration.jinit_GameConfiguration("Enemy Speed Challenge Level", jhaN71469, jhaN71492, smallIntegerSingletonFactory_l.getAt(10))
        Local jhaN71577:JInteger = smallIntegerSingletonFactory_l.getAt(3); Local jhaN71600:JInteger = smallIntegerSingletonFactory_l.getAt(1); Self.ATTACK_CHALLENGE_LEVEL = New GameConfiguration.jinit_GameConfiguration("Enemy Attack Challenge Level", jhaN71577, jhaN71600, smallIntegerSingletonFactory_l.getAt(10))
        Local jhaN71685:JInteger = smallIntegerSingletonFactory_l.getAt(5); Local jhaN71708:JInteger = smallIntegerSingletonFactory_l.getAt(1); Self.CONTROL_LEVEL = New GameConfiguration.jinit_GameConfiguration("Control Fidelity", jhaN71685, jhaN71708, smallIntegerSingletonFactory_l.getAt(10))
        Local jhaN71793:JInteger = smallIntegerSingletonFactory_l.getAt(5); Local jhaN71816:JInteger = smallIntegerSingletonFactory_l.getAt(1); Self.PLAYER_INPUT_WAIT = New GameConfiguration.jinit_GameConfiguration("Input Wait", jhaN71793, jhaN71816, smallIntegerSingletonFactory_l.getAt(10))
        Local jhaN71901:JInteger = smallIntegerSingletonFactory_l.getAt(5); Local jhaN71924:JInteger = smallIntegerSingletonFactory_l.getAt(1); Self.SPEED = New GameConfiguration.jinit_GameConfiguration("Game Speed (Device Specific)", jhaN71901, jhaN71924, smallIntegerSingletonFactory_l.getAt(10))
        Local jhaN72013:JInteger = smallIntegerSingletonFactory_l.getAt(6); Local jhaN72036:JInteger = smallIntegerSingletonFactory_l.getAt(0); Self.SOUND_VOLUME = New GameConfiguration.jinit_GameConfiguration("Sound Volume", jhaN72013, jhaN72036, smallIntegerSingletonFactory_l.getAt(10))
        Local jhaN72125:JInteger = smallIntegerSingletonFactory_l.getAt(20); Local jhaN72148:JInteger = smallIntegerSingletonFactory_l.getAt(1); Self.MAX_GAME_OBJECTS = New GameConfiguration.jinit_GameConfiguration("Max Game Objects", jhaN72125, jhaN72148, smallIntegerSingletonFactory_l.getAt(50))
        Local jhaN72233:JInteger = smallIntegerSingletonFactory_l.getAt(20); Local jhaN72256:JInteger = smallIntegerSingletonFactory_l.getAt(1); Self.MAX_LAYERS = New GameConfiguration.jinit_GameConfiguration("Max Layers", jhaN72233, jhaN72256, smallIntegerSingletonFactory_l.getAt(50))
        Return Self
    End Method
    

    Method load(abeClientInformation:AbeClientInformationInterface)
        Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
        Try
            Local smallIntegerSingletonFactory_l:SmallIntegerSingletonFactory = SmallIntegerSingletonFactory_S.getInstance()
            Local keyValuePersistance_l:KeyValuePersistance = GameConfigurationPersistanceSingleton_S.getInstance()
            keyValuePersistance_l.clear()
            keyValuePersistance_l.loadAll(abeClientInformation)
            Local list:BasicArrayList = keyValuePersistance_l.getIds()
            If list.size() > 0 Then
                Local hashtable:ABHashtable = keyValuePersistance_l.get(0)
                Local anyType:Object = Self.SCALE.getName()
                Local value:String = String(hashtable.get(anyType))
                Self.SCALE.setValue(smallIntegerSingletonFactory_l.getAt(JInteger_S.valueOf(value).intValue()))
            Else
                Self.logUtil_t.putF("No Game Configuration To Load", Self, commonStrings_l.LOAD)
            End If
        Catch e:Exception
            Self.logUtil_t.put(commonStrings_l.EXCEPTION_t, Self, commonStrings_l.LOAD, e)
        End Try
    End Method
    

    Method setGameControlFidelity(gameControlFidelity:Int)
        Self.gameControlFidelity_GameConfigurationCentral = gameControlFidelity
    End Method
    

    Method getGameControlFidelity:Int()
        Return Self.gameControlFidelity_GameConfigurationCentral
    End Method
    

    Method toString:String()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        Local commonStrings_l:CommonSeps = CommonSeps_S.getInstance()
        stringBuffer.append(commonStrings_l.COMMA_SEP)
        stringBuffer.append(Self.SCALE.getName())
        stringBuffer.append(commonStrings_l.EQUALS)
        stringBuffer.appendint(Self.SCALE.getValue().intValue())
        stringBuffer.append(commonStrings_l.COMMA_SEP)
        stringBuffer.append(Self.ORIENTATION.getName())
        stringBuffer.append(commonStrings_l.EQUALS)
        stringBuffer.appendint(Self.ORIENTATION.getValue().intValue())
        stringBuffer.append(commonStrings_l.COMMA_SEP)
        stringBuffer.append(Self.SENSOR_UPDATE_RATE.getName())
        stringBuffer.append(commonStrings_l.EQUALS)
        stringBuffer.appendint(Self.SENSOR_UPDATE_RATE.getValue().intValue())
        stringBuffer.append(commonStrings_l.COMMA_SEP)
        stringBuffer.append(Self.VIBRATION.getName())
        stringBuffer.append(commonStrings_l.EQUALS)
        stringBuffer.appendint(Self.VIBRATION.getValue().intValue())
        stringBuffer.append(commonStrings_l.COMMA_SEP)
        stringBuffer.append(Self.CHALLENGE_LEVEL.getName())
        stringBuffer.append(commonStrings_l.EQUALS)
        stringBuffer.appendint(Self.CHALLENGE_LEVEL.getValue().intValue())
        stringBuffer.append(commonStrings_l.COMMA_SEP)
        stringBuffer.append(Self.COLLIDE_DAMAGE.getName())
        stringBuffer.append(commonStrings_l.EQUALS)
        stringBuffer.appendint(Self.COLLIDE_DAMAGE.getValue().intValue())
        stringBuffer.append(commonStrings_l.COMMA_SEP)
        stringBuffer.append(Self.DURABILITY_CHALLENGE_LEVEL.getName())
        stringBuffer.append(commonStrings_l.EQUALS)
        stringBuffer.appendint(Self.DURABILITY_CHALLENGE_LEVEL.getValue().intValue())
        stringBuffer.append(commonStrings_l.COMMA_SEP)
        stringBuffer.append(Self.SPEED_CHALLENGE_LEVEL.getName())
        stringBuffer.append(commonStrings_l.EQUALS)
        stringBuffer.appendint(Self.SPEED_CHALLENGE_LEVEL.getValue().intValue())
        stringBuffer.append(commonStrings_l.COMMA_SEP)
        stringBuffer.append(Self.ATTACK_CHALLENGE_LEVEL.getName())
        stringBuffer.append(commonStrings_l.EQUALS)
        stringBuffer.appendint(Self.ATTACK_CHALLENGE_LEVEL.getValue().intValue())
        stringBuffer.append(commonStrings_l.COMMA_SEP)
        stringBuffer.append(Self.CONTROL_LEVEL.getName())
        stringBuffer.append(commonStrings_l.EQUALS)
        stringBuffer.appendint(Self.CONTROL_LEVEL.getValue().intValue())
        stringBuffer.append(commonStrings_l.COMMA_SEP)
        stringBuffer.append(Self.SPEED.getName())
        stringBuffer.append(commonStrings_l.EQUALS)
        stringBuffer.appendint(Self.SPEED.getValue().intValue())
        stringBuffer.append(commonStrings_l.COMMA_SEP)
        stringBuffer.append(Self.MAX_GAME_OBJECTS.getName())
        stringBuffer.append(commonStrings_l.EQUALS)
        stringBuffer.appendint(Self.MAX_GAME_OBJECTS.getValue().intValue())
        stringBuffer.append(commonStrings_l.COMMA_SEP)
        stringBuffer.append(Self.MAX_LAYERS.getName())
        stringBuffer.append(commonStrings_l.EQUALS)
        stringBuffer.appendint(Self.MAX_LAYERS.getValue().intValue())
        Return stringBuffer.toString()
    End Method
End Type

Type GameConfigurationCentral_S
    Global jinst:GameConfigurationCentral_S
    Field SINGLETON:Object

    Function jc:GameConfigurationCentral_S()
        If jinst = Null Then
            jinst = New GameConfigurationCentral_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.SINGLETON = NullUtil_S.getInstance().NULL_OBJECT
    End Method
    

    Function getInstance:GameConfigurationCentral()
        If GameConfigurationCentral_S.jc().SINGLETON = NullUtil_S.getInstance().NULL_OBJECT Then
            GameConfigurationCentral_S.jc().SINGLETON = New GameConfigurationCentral.jinit_GameConfigurationCentral()
        End If
        Return GameConfigurationCentral(GameConfigurationCentral_S.jc().SINGLETON)
    End Function
End Type

