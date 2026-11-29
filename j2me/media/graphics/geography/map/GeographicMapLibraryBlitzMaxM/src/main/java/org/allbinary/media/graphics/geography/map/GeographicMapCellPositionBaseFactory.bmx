' Generated Code Do Not Modify
' package org.allbinary.media.graphics.geography.map
' juses BasicGeographicMapCellPositionFactory BasicGeographicMap Exception

Type GeographicMapCellPositionBaseFactory Extends JObject

    Method jinit_GeographicMapCellPositionBaseFactory:GeographicMapCellPositionBaseFactory()
        Return Self
    End Method
    

    Method getInstance:BasicGeographicMapCellPositionFactory(geographicMapInterface:BasicGeographicMap)
        Return New BasicGeographicMapCellPositionFactory.jinit_BasicGeographicMapCellPositionFactory(geographicMapInterface)
    End Method
End Type

Type GeographicMapCellPositionBaseFactory_S
    Global jinst:GeographicMapCellPositionBaseFactory_S

    Function jc:GeographicMapCellPositionBaseFactory_S()
        If jinst = Null Then
            jinst = New GeographicMapCellPositionBaseFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

