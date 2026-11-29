' Generated Code Do Not Modify
' package org.allbinary.media.graphics.geography.pathfinding
' juses RuntimeException PathFinderGraphVisitorBase BasicGeographicMap

Type PathFinderGraphVisitorFactoryBase Extends JObject

    Method jinit_PathFinderGraphVisitorFactoryBase:PathFinderGraphVisitorFactoryBase()
        Return Self
    End Method
    

    Method getInstance:PathFinderGraphVisitorBase(geographicMapInterface:BasicGeographicMap)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
End Type

Type PathFinderGraphVisitorFactoryBase_S
    Global jinst:PathFinderGraphVisitorFactoryBase_S

    Function jc:PathFinderGraphVisitorFactoryBase_S()
        If jinst = Null Then
            jinst = New PathFinderGraphVisitorFactoryBase_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

