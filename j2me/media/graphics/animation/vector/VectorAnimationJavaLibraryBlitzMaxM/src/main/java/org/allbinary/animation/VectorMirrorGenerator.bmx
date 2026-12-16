' Generated Code Do Not Modify
' package org.allbinary.animation
' juses LogUtil VectorAnimationUtil PointFactory BasicArrayList BasicArrayListS CommonStrings NullUtil Exception BasicGraphicsPipeline

Type VectorMirrorGenerator Extends JObject
    Field logUtil_t:LogUtil
    Field vectorAnimationUtil_VectorMirrorGenerator_t:VectorAnimationUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_VectorMirrorGenerator()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.vectorAnimationUtil_VectorMirrorGenerator_t = VectorAnimationUtil_S.getInstance()
    End Method
    

    Method jinit_VectorMirrorGenerator:VectorMirrorGenerator()
        Self.jfields_VectorMirrorGenerator()
        Return Self
    End Method
    

    Method getInstance:Int[][][](points:Int[][][], width:Int)
        Try
            Local pointFactory_l:PointFactory = PointFactory_S.getInstance()
            Local pointBasicArrayList:BasicArrayList
            Local nextPoints:Int[][]
            Local size2:Int = 0
            Local size:Int = points.Length
            Local pointsBasicArrayList:BasicArrayList = New BasicArrayListS.jinit_BasicArrayListS(size)
            If 1 Then
                Local frame:Int = 0
                #jl1
                While frame < size
                nextPoints = points[frame]
                size2 = nextPoints.Length
                pointBasicArrayList = New BasicArrayListS.jinit_BasicArrayListS(size2)
                If 1 Then
                    Local index:Int = 0
                    #jl2
                    While index < size2
                    pointBasicArrayList.add(pointFactory_l.createXY(nextPoints[index][0], nextPoints[index][1]))
                        index :+ 1
                    Wend
                End If
                pointsBasicArrayList.add(pointBasicArrayList)
                    frame :+ 1
                Wend
            End If
            If 1 Then
                Local index:Int = 0
                #jl3
                While index < points.Length
                pointsBasicArrayList.add(Self.getInstance(BasicArrayList(pointsBasicArrayList.objectArray[index]), width))
                    index :+ 1
                Wend
            End If
            Local newPoints:Int[][][] = Self.vectorAnimationUtil_VectorMirrorGenerator_t.toAnimationArrayFromListOfPointList(pointsBasicArrayList)
            Return newPoints
        Catch e:Exception
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            Self.logUtil_t.put(commonStrings_l.EXCEPTION_t, Self, commonStrings_l.GET_INSTANCE, e)
            Return NullUtil_S.getInstance().NULL_INT_ARRAY_ARRAY_ARRAY
        End Try
        Return Null
    End Method
    

    Method getInstance:BasicArrayList(pointBasicArrayList:BasicArrayList, width:Int)
        Local graphicsPipe:BasicGraphicsPipeline = New BasicGraphicsPipeline.jinit_BasicGraphicsPipeline(pointBasicArrayList)
        graphicsPipe.createMatrix()
        graphicsPipe.mirror(width)
        Return graphicsPipe.getMatrix()
    End Method
End Type

Type VectorMirrorGenerator_S
    Global jinst:VectorMirrorGenerator_S
    Field instance:VectorMirrorGenerator

    Function jc:VectorMirrorGenerator_S()
        If jinst = Null Then
            jinst = New VectorMirrorGenerator_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New VectorMirrorGenerator.jinit_VectorMirrorGenerator()
    End Method
    

    Function getInstance:VectorMirrorGenerator()
        Return VectorMirrorGenerator_S.jc().instance
    End Function
End Type

