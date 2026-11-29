' Generated Code Do Not Modify
' package org.allbinary.game.configuration.feature
' juses Feature

Type SensorFeature Extends Feature
    

    Method jinit_SensorFeature:SensorFeature(name:String)
        Self.jinit_Feature(name)
        Return Self
    End Method
End Type

Type SensorFeature_S
    Global jinst:SensorFeature_S

    Function jc:SensorFeature_S()
        If jinst = Null Then
            jinst = New SensorFeature_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

