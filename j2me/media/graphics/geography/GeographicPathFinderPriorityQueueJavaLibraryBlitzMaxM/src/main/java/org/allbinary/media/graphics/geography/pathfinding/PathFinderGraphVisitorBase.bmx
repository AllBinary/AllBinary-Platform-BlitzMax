' Generated Code Do Not Modify
' package org.allbinary.media.graphics.geography.pathfinding
' juses RuntimeException BasicArrayList Exception

Type PathFinderGraphVisitorBase Extends JObject

    Method jinit_PathFinderGraphVisitorBase:PathFinderGraphVisitorBase()
        Return Self
    End Method
    

    Method visit(graph:Object, startPathFindingNodeList:BasicArrayList, endPathFindingNodeList:BasicArrayList)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method fixPath(startPathFindingNodeList:BasicArrayList, endPathFindingNodeList:BasicArrayList, pathList:BasicArrayList)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method isValid:Int(graphPath:Object)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getInvalidReason:String(graphPath:Object)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
End Type

Type PathFinderGraphVisitorBase_S
    Global jinst:PathFinderGraphVisitorBase_S

    Function jc:PathFinderGraphVisitorBase_S()
        If jinst = Null Then
            jinst = New PathFinderGraphVisitorBase_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

