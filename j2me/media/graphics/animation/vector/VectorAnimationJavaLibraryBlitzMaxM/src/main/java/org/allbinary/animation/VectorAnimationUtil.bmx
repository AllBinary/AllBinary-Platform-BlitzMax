' Generated Code Do Not Modify
' package org.allbinary.animation
' juses BasicArrayList GPoint

Type VectorAnimationUtil Extends JObject
    

    Method jinit_VectorAnimationUtil:VectorAnimationUtil()
        Return Self
    End Method
    

    Method toAnimationArrayFromListOfPointListWithPointsPerFrame:Int[][][](vector:BasicArrayList, pointsPerFrame:Int)
        Local size:Int = vector.size()
        Local points:Int[][][] = JR.jnewArray3_Int(size, pointsPerFrame, 2)
        Local nextBasicArrayList:BasicArrayList
        Local framePoints:Int[][]
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            nextBasicArrayList = BasicArrayList(vector.objectArray[index])
            framePoints = Self.toFrameArrayFromPointBasicArrayList(nextBasicArrayList)
            If 1 Then
                Local pointIndex:Int = 0
                #jl2
                While pointIndex < framePoints.Length
                points[index][pointIndex][0] = framePoints[pointIndex][0]
                points[index][pointIndex][1] = framePoints[pointIndex][1]
                    pointIndex :+ 1
                Wend
            End If
                index :+ 1
            Wend
        End If
        Return points
    End Method
    

    Method toAnimationArrayFromListOfPointList:Int[][][](vector:BasicArrayList)
        Local size:Int = vector.size()
        Local points:Int[][][] = JR.jnewArray3_Int(size, 0, 0)
        Local nextBasicArrayList:BasicArrayList
        Local framePoints:Int[][]
        If 1 Then
            Local index:Int = 0
            #jl3
            While index < size
            nextBasicArrayList = BasicArrayList(vector.objectArray[index])
            framePoints = Self.toFrameArrayFromPointBasicArrayList(nextBasicArrayList)
            points[index] = JR.jnewArray2_Int(framePoints.Length, 2)
            If 1 Then
                Local pointIndex:Int = 0
                #jl4
                While pointIndex < framePoints.Length
                points[index][pointIndex][0] = framePoints[pointIndex][0]
                points[index][pointIndex][1] = framePoints[pointIndex][1]
                    pointIndex :+ 1
                Wend
            End If
                index :+ 1
            Wend
        End If
        Return points
    End Method
    

    Method toFrameArrayFromPointBasicArrayList:Int[][](list:BasicArrayList)
        Local points:Int[][] = JR.jnewArray2_Int(list.size(), 2)
        Local size:Int = list.size()
        If 1 Then
            Local index:Int = 0
            #jl5
            While index < size
            Local nextPoint:GPoint = GPoint(list.objectArray[index])
            points[index][0] = nextPoint.getX()
            points[index][1] = nextPoint.getY()
                index :+ 1
            Wend
        End If
        Return points
    End Method
End Type

Type VectorAnimationUtil_S
    Global jinst:VectorAnimationUtil_S
    Field instance:VectorAnimationUtil

    Function jc:VectorAnimationUtil_S()
        If jinst = Null Then
            jinst = New VectorAnimationUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New VectorAnimationUtil.jinit_VectorAnimationUtil()
    End Method
    

    Function getInstance:VectorAnimationUtil()
        Return VectorAnimationUtil_S.jc().instance
    End Function
End Type

