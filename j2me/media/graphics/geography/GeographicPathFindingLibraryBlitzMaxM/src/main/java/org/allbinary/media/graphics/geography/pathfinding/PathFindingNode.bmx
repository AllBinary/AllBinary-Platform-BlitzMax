' Generated Code Do Not Modify
' package org.allbinary.media.graphics.geography.pathfinding
' juses NullUtil SimpleGeographicMapCellPositionFactory GeographicMapCellPosition Exception StringMaker CommonLabels CommonSeps

Type PathFindingNode Extends JObject
    Field parent:Object
    Field geographicMapCellPosition_t:GeographicMapCellPosition

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_PathFindingNode()
        Self.parent = NullUtil_S.getInstance().NULL_OBJECT
        Self.geographicMapCellPosition_t = SimpleGeographicMapCellPositionFactory_S.jc().NULL_GEOGRAPHIC_MAP_CELL_POSITION
    End Method
    

    Method jinit_PathFindingNode:PathFindingNode(parent:Object, geographicMapCellPosition_l:GeographicMapCellPosition)
        Self.jfields_PathFindingNode()
        Self.parent = parent
        Self.setGeographicMapCellPositionP(geographicMapCellPosition_l)
        If Self.geographicMapCellPosition_t = SimpleGeographicMapCellPositionFactory_S.jc().NULL_GEOGRAPHIC_MAP_CELL_POSITION Then
            Throw New Exception.jinit_Exception("No GeographicMapCellPosition")
        End If
        Return Self
    End Method
    

    Method getParentP:PathFindingNode()
        Return PathFindingNode(Self.parent)
    End Method
    

    Method setGeographicMapCellPositionP(geographicMapCellPosition_l:GeographicMapCellPosition)
        Self.geographicMapCellPosition_t = geographicMapCellPosition_l
    End Method
    

    Method toString:String()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(JR.className(Self))
        stringBuffer.append(CommonLabels_S.getInstance().COLON_SEP)
        stringBuffer.append(" Path: ")
        stringBuffer.append(Self.geographicMapCellPosition_t.toString())
        Local pathFindingNode_l:PathFindingNode = Self.getParentP()
        #jl1
        While pathFindingNode_l <> Null
            stringBuffer.append(pathFindingNode_l.geographicMapCellPosition_t.toString())
            stringBuffer.append(CommonSeps_S.getInstance().SPACE)
            pathFindingNode_l = pathFindingNode_l.getParentP()
        Wend
        Return stringBuffer.toString()
    End Method
End Type

Type PathFindingNode_S
    Global jinst:PathFindingNode_S

    Function jc:PathFindingNode_S()
        If jinst = Null Then
            jinst = New PathFindingNode_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

