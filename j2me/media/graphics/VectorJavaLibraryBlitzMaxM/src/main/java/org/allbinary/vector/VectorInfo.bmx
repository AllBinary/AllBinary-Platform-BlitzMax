' Generated Code Do Not Modify
' package org.allbinary.vector
' juses

Type VectorInfo Extends JObject
    Field width_VectorInfo:Int
    Field height_VectorInfo:Int
    Field points_VectorInfo:Int[][]
    Field totalFrames_VectorInfo:Int
    

    Method jinit_VectorInfo:VectorInfo(width:Int, height:Int, points:Int[][], totalFrames:Int)
        Self.width_VectorInfo = width
        Self.height_VectorInfo = height
        Self.points_VectorInfo = points
        Self.totalFrames_VectorInfo = totalFrames
        Return Self
    End Method
    

    Method getWidth:Int()
        Return Self.width_VectorInfo
    End Method
    

    Method setWidth(width:Int)
        Self.width_VectorInfo = width
    End Method
    

    Method getHeight:Int()
        Return Self.height_VectorInfo
    End Method
    

    Method setHeight(height:Int)
        Self.height_VectorInfo = height
    End Method
    

    Method getPoints:Int[][]()
        Return Self.points_VectorInfo
    End Method
    

    Method setPoints(points:Int[][])
        Self.points_VectorInfo = points
    End Method
    

    Method getTotalFrames:Int()
        Return Self.totalFrames_VectorInfo
    End Method
    

    Method setTotalFrames(totalFrames:Int)
        Self.totalFrames_VectorInfo = totalFrames
    End Method
End Type

Type VectorInfo_S
    Global jinst:VectorInfo_S

    Function jc:VectorInfo_S()
        If jinst = Null Then
            jinst = New VectorInfo_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

