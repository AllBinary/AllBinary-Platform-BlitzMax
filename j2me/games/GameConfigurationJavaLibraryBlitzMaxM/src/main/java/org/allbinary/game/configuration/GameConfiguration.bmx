' Generated Code Do Not Modify
' package org.allbinary.game.configuration
' juses JInteger StringUtil SmallIntegerSingletonFactory BooleanFactory JBoolean GameConfigurationSingleton GameFeatureEventHandler GameFeatureEvent StringMaker Exception

Type GameConfiguration Extends JObject
    Field name_GameConfiguration:String
    Field defaultValue_GameConfiguration:JInteger
    Field value_GameConfiguration:JInteger
    Field minValue_GameConfiguration:JInteger
    Field maxValue_GameConfiguration:JInteger
    Field modifiable_GameConfiguration:JBoolean

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GameConfiguration()
        Self.name_GameConfiguration = StringUtil_S.getInstance().EMPTY_STRING
        Self.defaultValue_GameConfiguration = SmallIntegerSingletonFactory_S.getInstance().getAt(0)
        Self.value_GameConfiguration = GameConfiguration_S.jc().MIN_VALUE
        Self.minValue_GameConfiguration = Self.defaultValue_GameConfiguration
        Self.maxValue_GameConfiguration = Self.defaultValue_GameConfiguration
        Self.modifiable_GameConfiguration = BooleanFactory_S.getInstance().TRUE_
    End Method
    

    Method jinit_GameConfiguration:GameConfiguration(name:String, defaultValue:JInteger, minValue:JInteger, maxValue:JInteger)
        Self.jfields_GameConfiguration()
        Self.setName(name)
        Self.setDefaultValue(defaultValue)
        Self.value_GameConfiguration = JR.boxInteger(Self.getDefaultValue())
        Self.setMinValue(minValue)
        Self.setMaxValue(maxValue)
        GameConfigurationSingleton_S.getInstance().getHashtable().put(Self.getName(), Self)
        Return Self
    End Method
    

    Method setValue(value:JInteger)
        If Self.value_GameConfiguration <> value Then
            Local oldValue:JInteger = Self.value_GameConfiguration
            Self.value_GameConfiguration = value
            GameFeatureEventHandler_S.getInstance().fireEvent(New GameFeatureEvent.jinit_GameFeatureEvent(Self, New StringMaker.jinit_StringMaker().append(Self.name_GameConfiguration).append(" value: from: ").appendint(oldValue.intValue()).append(" to ").appendint(Self.value_GameConfiguration.intValue()).toString()))
        End If
    End Method
    

    Method getValue:JInteger()
        Return Self.value_GameConfiguration
    End Method
    

    Method setMaxValue(maxValue:JInteger)
        Self.maxValue_GameConfiguration = maxValue
    End Method
    

    Method getMaxValue:JInteger()
        Return Self.maxValue_GameConfiguration
    End Method
    

    Method setMinValue(minValue:JInteger)
        Self.minValue_GameConfiguration = minValue
    End Method
    

    Method getMinValue:JInteger()
        Return Self.minValue_GameConfiguration
    End Method
    

    Method setName(name:String)
        Self.name_GameConfiguration = name
    End Method
    

    Method getName:String()
        Return Self.name_GameConfiguration
    End Method
    

    Method setDefaultValue(defaultValue:JInteger)
        Self.defaultValue_GameConfiguration = defaultValue
    End Method
    

    Method getDefaultValue:JInteger()
        Return Self.defaultValue_GameConfiguration
    End Method
    

    Method setDefault()
        Self.setValue(Self.getDefaultValue())
    End Method
    

    Method toString:String()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append("Name: ")
        stringBuffer.append(Self.name_GameConfiguration)
        stringBuffer.append(" Min: ")
        stringBuffer.appendint(Self.getMinValue().intValue())
        stringBuffer.append(" Max: ")
        stringBuffer.appendint(Self.getMaxValue().intValue())
        stringBuffer.append(" Value: ")
        stringBuffer.appendint(Self.getValue().intValue())
        stringBuffer.append(" Default: ")
        stringBuffer.appendint(Self.getDefaultValue().intValue())
        stringBuffer.append(" Modifiable: ")
        stringBuffer.appendboolean(Self.isModifiable().booleanValue())
        Return stringBuffer.toString()
    End Method
    

    Method setModifiable(modifiable:JBoolean)
        Self.modifiable_GameConfiguration = modifiable
    End Method
    

    Method isModifiable:JBoolean()
        Return Self.modifiable_GameConfiguration
    End Method
End Type

Type GameConfiguration_S
    Global jinst:GameConfiguration_S
    Field MIN_VALUE:JInteger

    Function jc:GameConfiguration_S()
        If jinst = Null Then
            jinst = New GameConfiguration_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.MIN_VALUE = New JInteger.jinit_JInteger(JInteger_S.jc().MIN_VALUE)
    End Method
End Type

