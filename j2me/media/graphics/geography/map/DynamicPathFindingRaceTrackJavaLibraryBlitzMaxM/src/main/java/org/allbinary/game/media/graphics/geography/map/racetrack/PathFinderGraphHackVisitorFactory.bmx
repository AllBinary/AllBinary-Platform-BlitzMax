' Generated Code Do Not Modify
' package org.allbinary.game.media.graphics.geography.map.racetrack
' juses PathFinderGraphVisitorFactoryBase PathFinderGraphHackVisitor PathFinderGraphVisitorBase BasicGeographicMap

Type PathFinderGraphHackVisitorFactory Extends PathFinderGraphVisitorFactoryBase
    Field edgeMinimum_PathFinderGraphHackVisitorFactory:Int
    Field minPathWeight_PathFinderGraphHackVisitorFactory:Int
    Field maxPathWeight_PathFinderGraphHackVisitorFactory:Int
    

    Method jinit_PathFinderGraphHackVisitorFactory:PathFinderGraphHackVisitorFactory(edgeMinimum:Int, minPathWeight:Int, maxPathWeight:Int)
        Self.jinit_PathFinderGraphVisitorFactoryBase()
        Self.edgeMinimum_PathFinderGraphHackVisitorFactory = edgeMinimum
        Self.minPathWeight_PathFinderGraphHackVisitorFactory = minPathWeight
        Self.maxPathWeight_PathFinderGraphHackVisitorFactory = maxPathWeight
        Return Self
    End Method
    

    Method getInstance:PathFinderGraphVisitorBase(geographicMapInterface:BasicGeographicMap)
        Return New PathFinderGraphHackVisitor.jinit_PathFinderGraphHackVisitor(geographicMapInterface, Self.edgeMinimum_PathFinderGraphHackVisitorFactory, Self.minPathWeight_PathFinderGraphHackVisitorFactory, Self.maxPathWeight_PathFinderGraphHackVisitorFactory)
    End Method
End Type

Type PathFinderGraphHackVisitorFactory_S
    Global jinst:PathFinderGraphHackVisitorFactory_S

    Function jc:PathFinderGraphHackVisitorFactory_S()
        If jinst = Null Then
            jinst = New PathFinderGraphHackVisitorFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

