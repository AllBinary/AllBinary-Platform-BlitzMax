' Generated Code Do Not Modify
' package org.allbinary.game.configuration.feature
' juses NullUtil LogUtil CommonStrings BasicArrayList BasicArrayListD Feature Exception StringMaker CommonLabels GameFeatureEventHandler GameFeatureEvent GameFeatureFactory InputFeatureFactory SensorFeatureFactory TouchFeatureFactory OperatingSystemFactory GenericOperatingSystem MainFeatureFactory PreLogUtil

Type Features Extends JObject
    Field logUtil_t:LogUtil
    Field commonStrings_Features_t:CommonStrings
    Field list_Features_t:BasicArrayList
    Field defaultList_Features:BasicArrayList

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_Features()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_Features_t = CommonStrings_S.getInstance()
    End Method
    

    Method jinit_Features:Features()
        Self.jfields_Features()
        Self.list_Features_t = New BasicArrayListD.jinit_BasicArrayListD()
        Self.defaultList_Features = New BasicArrayListD.jinit_BasicArrayListD()
        Self.init()
        Return Self
    End Method
    

    Method addDefault(gameFeature:Feature)
        Self.add(gameFeature)
        If (Not Self.defaultList_Features.contains(gameFeature)) Then
            Self.defaultList_Features.add(gameFeature)
        End If
    End Method
    

    Method add(gameFeature:Feature)
        If (Not Self.list_Features_t.contains(gameFeature)) Then
            Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append(CommonLabels_S.getInstance().START_LABEL).append(gameFeature.toString()).toString(), Self, Self.commonStrings_Features_t.ADD)
            Self.list_Features_t.add(gameFeature)
            GameFeatureEventHandler_S.getInstance().fireEvent(New GameFeatureEvent.jinit_GameFeatureEvent(gameFeature, gameFeature.toString()))
        End If
    End Method
    

    Method removeDefault(gameFeature:Feature)
        Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append(CommonLabels_S.getInstance().START_LABEL).append(gameFeature.toString()).toString(), Self, "removeDefault")
        Self.remove(gameFeature)
        Self.defaultList_Features.remove(gameFeature)
    End Method
    

    Method remove(gameFeature:Feature)
        If Self.list_Features_t.contains(gameFeature) Then
            Self.logUtil_t.putF(Self.commonStrings_Features_t.START, Self, Self.commonStrings_Features_t.REMOVE)
            Self.list_Features_t.remove(gameFeature)
            GameFeatureEventHandler_S.getInstance().fireEvent(New GameFeatureEvent.jinit_GameFeatureEvent(gameFeature, gameFeature.toString()))
        End If
    End Method
    

    Method init()
        Try
            Local gameFeatureFactory_l:GameFeatureFactory = GameFeatureFactory_S.getInstance()
            Local inputFeatureFactory_l:InputFeatureFactory = InputFeatureFactory_S.getInstance()
            Local sensorFeatureFactory_l:SensorFeatureFactory = SensorFeatureFactory_S.getInstance()
            Local touchFeatureFactory_l:TouchFeatureFactory = TouchFeatureFactory_S.getInstance()
            Self.addDefault(gameFeatureFactory_l.ARTIFICIAL_INTELLEGENCE_PROCESSOR)
            Self.addDefault(gameFeatureFactory_l.COLLIDABLE_INTERFACE_LAYER_PROCESSOR)
            Self.addDefault(gameFeatureFactory_l.GAME_INPUT_LAYER_PROCESSOR)
            Self.addDefault(gameFeatureFactory_l.TICKABLE_LAYER_PROCESSOR)
            Self.addDefault(inputFeatureFactory_l.MULTI_KEY_PRESS)
            Self.addDefault(inputFeatureFactory_l.REMOVE_DUPLICATE_KEY_PRESSES)
            Self.addDefault(gameFeatureFactory_l.SCREEN_SHAKE)
            Self.addDefault(gameFeatureFactory_l.POST_IMAGE_LOADING_MODIFICATION)
            Local operatingSystemInterface:GenericOperatingSystem = OperatingSystemFactory_S.getInstance().getOperatingSystemInstance()
            If operatingSystemInterface.isOverScan() Then
                Self.addDefault(sensorFeatureFactory_l.NO_ORIENTATION)
                Self.addDefault(touchFeatureFactory_l.HIDE_SCREEN_BUTTONS)
            Else
                Self.addDefault(sensorFeatureFactory_l.ORIENTATION_SENSORS)
                Self.addDefault(touchFeatureFactory_l.AUTO_HIDE_SHOW_SCREEN_BUTTONS)
            End If
            Self.addDefault(touchFeatureFactory_l.TOUCH_ENABLED)
            Self.addDefault(MainFeatureFactory_S.getInstance().FULL_SCREEN)
            Self.addDefault(MainFeatureFactory_S.getInstance().LOAD_ONDEMAND)
        Catch e:Exception
            PreLogUtil_S.putOE(Self.commonStrings_Features_t.EXCEPTION_t, Self, Self.commonStrings_Features_t.INIT, e)
        End Try
    End Method
    

    Method isDefault:Int(gameFeature:Feature)
        Return Self.defaultList_Features.contains(gameFeature)
    End Method
    

    Method isFeature:Int(gameFeature:Feature)
        Return Self.list_Features_t.contains(gameFeature)
    End Method
    

    Method toggle(gameFeature:Feature)
        If Self.isFeature(gameFeature) Then
            Self.remove(gameFeature)
        Else
            Self.add(gameFeature)
        End If
    End Method
End Type

Type Features_S
    Global jinst:Features_S
    Field SINGLETON:Object

    Function jc:Features_S()
        If jinst = Null Then
            jinst = New Features_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.SINGLETON = NullUtil_S.getInstance().NULL_OBJECT
    End Method
    

    Function getInstance:Features()
        If Features_S.jc().SINGLETON = NullUtil_S.getInstance().NULL_OBJECT Then
            Features_S.jc().SINGLETON = New Features.jinit_Features()
        End If
        Return Features(Features_S.jc().SINGLETON)
    End Function
End Type

