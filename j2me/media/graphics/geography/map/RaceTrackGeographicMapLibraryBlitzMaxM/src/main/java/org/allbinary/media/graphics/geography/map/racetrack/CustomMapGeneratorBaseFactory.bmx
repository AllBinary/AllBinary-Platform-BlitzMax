' Generated Code Do Not Modify
' package org.allbinary.media.graphics.geography.map.racetrack
' juses CustomMapGeneratorBase RaceTrackGeographicMap Exception

Type CustomMapGeneratorBaseFactory Extends JObject
    

    Method jinit_CustomMapGeneratorBaseFactory:CustomMapGeneratorBaseFactory()
        Return Self
    End Method
    

    Method create:CustomMapGeneratorBase(raceTrackGeographicMap_l:RaceTrackGeographicMap)
        Return New CustomMapGeneratorBase.jinit_CustomMapGeneratorBase()
    End Method
End Type

Type CustomMapGeneratorBaseFactory_S
    Global jinst:CustomMapGeneratorBaseFactory_S
    Field instance:CustomMapGeneratorBaseFactory

    Function jc:CustomMapGeneratorBaseFactory_S()
        If jinst = Null Then
            jinst = New CustomMapGeneratorBaseFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New CustomMapGeneratorBaseFactory.jinit_CustomMapGeneratorBaseFactory()
    End Method
    

    Function getInstance:CustomMapGeneratorBaseFactory()
        Return CustomMapGeneratorBaseFactory_S.jc().instance
    End Function
End Type

