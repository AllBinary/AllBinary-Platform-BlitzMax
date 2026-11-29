' Generated Code Do Not Modify
' package org.allbinary.graphics.j2me.workarea.tools
' juses PointsInterface BasicArrayList BasicArrayListD

Type Points Extends JObject Implements PointsInterface
    Field pointVector_Points:BasicArrayList
    

    Method jinit_Points:Points()
        Self.pointVector_Points = New BasicArrayListD.jinit_BasicArrayListD()
        Return Self
    End Method
    

    Method init()
        Self.pointVector_Points.clear()
    End Method
    

    Method getPoints:BasicArrayList()
        Return Self.pointVector_Points
    End Method
    

    Method addPoints(vector:BasicArrayList)
        Self.pointVector_Points.addAll2(vector)
    End Method
    

    Method isValid:Int()
        If Self.pointVector_Points.size() > 1 Then
            Return True
        Else
            Return False
        End If
        Return False
    End Method
    

    Method getSize:Int()
        Return Self.pointVector_Points.size()
    End Method
End Type

Type Points_S
    Global jinst:Points_S

    Function jc:Points_S()
        If jinst = Null Then
            jinst = New Points_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

