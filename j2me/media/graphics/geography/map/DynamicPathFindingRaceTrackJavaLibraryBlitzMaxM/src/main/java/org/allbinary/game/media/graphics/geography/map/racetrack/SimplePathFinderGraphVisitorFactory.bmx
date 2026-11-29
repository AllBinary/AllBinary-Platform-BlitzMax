' Generated Code Do Not Modify
' package org.allbinary.game.media.graphics.geography.map.racetrack
' juses PathFinderGraphVisitorFactoryBase BasePathFinderGraphVisitor PathFinderGraphVisitorBase BasicGeographicMap

Type SimplePathFinderGraphVisitorFactory Extends PathFinderGraphVisitorFactoryBase
    Field edgeMinimum_SimplePathFinderGraphVisitorFactory:Int
    Field minPathWeight_SimplePathFinderGraphVisitorFactory:Int
    Field maxPathWeight_SimplePathFinderGraphVisitorFactory:Int
    

    Method jinit_SimplePathFinderGraphVisitorFactory:SimplePathFinderGraphVisitorFactory(edgeMinimum:Int, minPathWeight:Int, maxPathWeight:Int)
        Self.jinit_PathFinderGraphVisitorFactoryBase()
        Self.edgeMinimum_SimplePathFinderGraphVisitorFactory = edgeMinimum
        Self.minPathWeight_SimplePathFinderGraphVisitorFactory = minPathWeight
        Self.maxPathWeight_SimplePathFinderGraphVisitorFactory = maxPathWeight
        Return Self
    End Method
    

    Method getInstance:PathFinderGraphVisitorBase(geographicMapInterface:BasicGeographicMap)
        Return New BasePathFinderGraphVisitor.jinit_BasePathFinderGraphVisitor(geographicMapInterface, Self.edgeMinimum_SimplePathFinderGraphVisitorFactory, Self.minPathWeight_SimplePathFinderGraphVisitorFactory, Self.maxPathWeight_SimplePathFinderGraphVisitorFactory)
    End Method
End Type

Type SimplePathFinderGraphVisitorFactory_S
    Global jinst:SimplePathFinderGraphVisitorFactory_S

    Function jc:SimplePathFinderGraphVisitorFactory_S()
        If jinst = Null Then
            jinst = New SimplePathFinderGraphVisitorFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

