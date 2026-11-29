' Generated Code Do Not Modify
' package org.allbinary.input.automation
' juses Point

Type PointFactory Extends JObject
    

    Method jinit_PointFactory:PointFactory()
        Return Self
    End Method
End Type

Type PointFactory_S
    Global jinst:PointFactory_S
    Field pointArray:Point[][]

    Function jc:PointFactory_S()
        If jinst = Null Then
            jinst = New PointFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.pointArray = PointFactory_S.jnewArray2_Point(3000, 3000)
    End Method

    Function jnewArray2_Point:Point[][](a:Int, b:Int)
        Local result:Point[][] = New Point[][a]
        For Local i:Int = 0 Until a
            result[i] = New Point[b]
        Next
        Return result
    End Function
    

    Function getInstance:Point(x:Int, y:Int)
        Local point_l:Point = PointFactory_S.jc().pointArray[x][y]
        If point_l = Null Then
            PointFactory_S.jc().pointArray[x][y] = New Point.jinit_Point(x, y)
            point_l = PointFactory_S.jc().pointArray[x][y]
        End If
        Return point_l
    End Function
End Type

