' Generated Code Do Not Modify
' package org.allbinary.media.graphics.geography.map.racetrack
' juses CustomMapGeneratorBaseFactory CustomMapGenerator CustomMapGeneratorBase RaceTrackGeographicMap Exception

Type CustomMapGeneratorFactory Extends CustomMapGeneratorBaseFactory

    Method jinit_CustomMapGeneratorFactory:CustomMapGeneratorFactory()
        Self.jinit_CustomMapGeneratorBaseFactory()
        Return Self
    End Method
    

    Method create:CustomMapGeneratorBase(raceTrackGeographicMap_l:RaceTrackGeographicMap)
        Return New CustomMapGenerator.jinit_CustomMapGenerator(raceTrackGeographicMap_l)
    End Method
End Type

Type CustomMapGeneratorFactory_S
    Global jinst:CustomMapGeneratorFactory_S

    Function jc:CustomMapGeneratorFactory_S()
        If jinst = Null Then
            jinst = New CustomMapGeneratorFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

