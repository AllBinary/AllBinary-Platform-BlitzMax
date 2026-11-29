' Generated Code Do Not Modify
' package org.allbinary.game.configuration
' juses Init OrientationData GameFeatureChoiceGroups BasicArrayList InGameFeatureChoiceGroups Features TouchFeatureFactory BasicArrayListD SensorFeatureFactory

Type InGameFeatures Extends Init

    Method jinit_InGameFeatures:InGameFeatures()
        Self.jinit_Init()
        Return Self
    End Method
    

    Method init()
        Local LABEL:String = "Screen Buttons"
        Local orientationData_l:OrientationData = OrientationData_S.getInstance()
        Local exclusiveOrientationSensorVector:BasicArrayList = BasicArrayList(GameFeatureChoiceGroups_S.getExclusiveInstance().get().get(orientationData_l.ORIENTATION_SENSOR_INPUT))
        Local inGameFeatureChoiceGroups_l:InGameFeatureChoiceGroups = InGameFeatureChoiceGroups_S.getExclusiveInstance()
        If exclusiveOrientationSensorVector <> Null Then
            Local inGameExclusiveOrientationSensorVectorCanBeNull:Object = inGameFeatureChoiceGroups_l.get().get(orientationData_l.ORIENTATION_SENSOR_INPUT)
            If inGameExclusiveOrientationSensorVectorCanBeNull = Null Then
                Self.addToInGameMenu()
            Else
                Local inGameExclusiveOrientationSensorVector:BasicArrayList = BasicArrayList(inGameExclusiveOrientationSensorVectorCanBeNull)
                If inGameExclusiveOrientationSensorVector.size() = 0 Then
                    Self.addToInGameMenu()
                End If
            End If
        End If
        Local features_l:Features = Features_S.getInstance()
        If (features_l.isFeature(TouchFeatureFactory_S.getInstance().SHOW_SCREEN_BUTTONS) Or features_l.isFeature(TouchFeatureFactory_S.getInstance().AUTO_HIDE_SHOW_SCREEN_BUTTONS)) Or features_l.isFeature(TouchFeatureFactory_S.getInstance().HIDE_SCREEN_BUTTONS) Then
            Local exclusiveScreenButtonsVector:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
            Local touchFeatureFactory_l:TouchFeatureFactory = TouchFeatureFactory_S.getInstance()
            exclusiveScreenButtonsVector.add(touchFeatureFactory_l.AUTO_HIDE_SHOW_SCREEN_BUTTONS)
            exclusiveScreenButtonsVector.add(touchFeatureFactory_l.SHOW_SCREEN_BUTTONS)
            exclusiveScreenButtonsVector.add(touchFeatureFactory_l.HIDE_SCREEN_BUTTONS)
            inGameFeatureChoiceGroups_l.add(LABEL, exclusiveScreenButtonsVector)
        End If
    End Method
    

    Method addToInGameMenu()
        Local orientationData_l:OrientationData = OrientationData_S.getInstance()
        Local inGameExclusiveOrientationSensorVector:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
        inGameExclusiveOrientationSensorVector.add(SensorFeatureFactory_S.getInstance().ORIENTATION_SENSORS)
        inGameExclusiveOrientationSensorVector.add(SensorFeatureFactory_S.getInstance().NO_ORIENTATION)
        InGameFeatureChoiceGroups_S.getExclusiveInstance().add(orientationData_l.ORIENTATION_SENSOR_INPUT, inGameExclusiveOrientationSensorVector)
    End Method
    

    Method isAny:Int()
        Local features_l:Features = Features_S.getInstance()
        Local touchFeatureFactory_l:TouchFeatureFactory = TouchFeatureFactory_S.getInstance()
        If (features_l.isFeature(touchFeatureFactory_l.SHOW_SCREEN_BUTTONS) Or features_l.isFeature(touchFeatureFactory_l.AUTO_HIDE_SHOW_SCREEN_BUTTONS)) Or features_l.isFeature(touchFeatureFactory_l.HIDE_SCREEN_BUTTONS) Then
            Return True
        End If
        Local exclusiveOrientationSensorVector:BasicArrayList = BasicArrayList(GameFeatureChoiceGroups_S.getExclusiveInstance().get().get(OrientationData_S.getInstance().ORIENTATION_SENSOR_INPUT))
        If exclusiveOrientationSensorVector <> Null Then
            Return True
        End If
        Return False
    End Method
End Type

Type InGameFeatures_S
    Global jinst:InGameFeatures_S

    Function jc:InGameFeatures_S()
        If jinst = Null Then
            jinst = New InGameFeatures_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

