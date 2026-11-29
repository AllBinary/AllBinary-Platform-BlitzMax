' Generated Code Do Not Modify
' package org.allbinary.vector
' juses

Type PointsUtil Extends JObject

    Method jinit_PointsUtil:PointsUtil()
        Return Self
    End Method
    

    Method adjustXY:Int[][][](points:Int[][][], x:Int, y:Int)
        Local size:Int = points.Length
        Local newPoints:Int[][][] = JR.jnewArray3_Int(size, 0, 0)
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            Local size2:Int = points[index].Length
            newPoints[index] = JR.jnewArray2_Int(size2, 2)
            If 1 Then
                Local index2:Int = 0
                #jl2
                While index2 < size2
                If points[index][index2][0] <> 1000 Then
                    newPoints[index][index2][0] = points[index][index2][0] + x
                    newPoints[index][index2][1] = points[index][index2][1] + y
                Else
                    newPoints[index][index2][0] = 1000
                    newPoints[index][index2][1] = 1000
                End If
                    index2 :+ 1
                Wend
            End If
                index :+ 1
            Wend
        End If
        Return newPoints
    End Method
    

    Method adjust:Int[][](points:Int[][], both:Int)
        Return Self.adjust(points, both, both)
    End Method
    

    Method adjust:Int[][](points:Int[][], x:Int, y:Int)
        Local newPoints:Int[][] = JR.jnewArray2_Int(points.Length, 2)
        If 1 Then
            Local index2:Int = 0
            #jl3
            While index2 < points.Length
            If points[index2][0] <> 1000 Then
                newPoints[index2][0] = points[index2][0] + x
                newPoints[index2][1] = points[index2][1] + y
            Else
                newPoints[index2][0] = 1000
                newPoints[index2][1] = 1000
            End If
                index2 :+ 1
            Wend
        End If
        Return newPoints
    End Method
End Type

Type PointsUtil_S
    Global jinst:PointsUtil_S
    Field instance:PointsUtil

    Function jc:PointsUtil_S()
        If jinst = Null Then
            jinst = New PointsUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New PointsUtil.jinit_PointsUtil()
    End Method
    

    Function getInstance:PointsUtil()
        Return PointsUtil_S.jc().instance
    End Function
End Type

