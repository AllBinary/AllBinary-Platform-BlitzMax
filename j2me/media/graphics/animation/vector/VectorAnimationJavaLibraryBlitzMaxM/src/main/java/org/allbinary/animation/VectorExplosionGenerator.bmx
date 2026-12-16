' Generated Code Do Not Modify
' package org.allbinary.animation
' juses VectorExplosionType VectorAnimationUtil GPoint BasicArrayList Exception BasicArrayListS RandomRotationFactory BasicArrayListD RandomTranslation PointFactory

Type VectorExplosionGenerator Extends JObject
    Field RANDOM_t:VectorExplosionType
    Field ROTATION:VectorExplosionType
    Field vectorAnimationUtil_VectorExplosionGenerator_t:VectorAnimationUtil
    Field randomRotationFactory_VectorExplosionGenerator_t:RandomRotationFactory

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_VectorExplosionGenerator()
        Self.RANDOM_t = New VectorExplosionType.jinit_VectorExplosionType()
        Self.ROTATION = New VectorExplosionType.jinit_VectorExplosionType()
        Self.vectorAnimationUtil_VectorExplosionGenerator_t = VectorAnimationUtil_S.getInstance()
        Self.randomRotationFactory_VectorExplosionGenerator_t = RandomRotationFactory_S.getInstance()
    End Method
    

    Method jinit_VectorExplosionGenerator:VectorExplosionGenerator()
        Self.jfields_VectorExplosionGenerator()
        Return Self
    End Method
    

    Method createList:BasicArrayList(list:BasicArrayList, howMuch:Int, type_:VectorExplosionType)
        Local point:GPoint
        Local size:Int = list.size()
        Local points:Int[][] = JR.jnewArray2_Int(size, 2)
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            point = GPoint(list.objectArray[index])
            points[index][0] = point.getX()
            points[index][1] = point.getY()
                index :+ 1
            Wend
        End If
        Return Self.createListFromPoints(list, points, howMuch, type_)
    End Method
    

    Method getInstance:Int[][][](points:Int[][], howMuch:Int, type_:VectorExplosionType)
        Local pointsBasicArrayList:BasicArrayList = Self.getInstanceStartFrame(points, howMuch, type_, True)
        Local tempBasicArrayList:BasicArrayList = BasicArrayList(pointsBasicArrayList.objectArray[0])
        Local newPoints:Int[][][] = Self.vectorAnimationUtil_VectorExplosionGenerator_t.toAnimationArrayFromListOfPointListWithPointsPerFrame(pointsBasicArrayList, tempBasicArrayList.size())
        Return newPoints
    End Method
    

    Method getInstanceStartFrame:BasicArrayList(points:Int[][], howMuch:Int, type_:VectorExplosionType, startFrame:Int)
        Try
            Local pointsBasicArrayList:BasicArrayList = New BasicArrayListS.jinit_BasicArrayListS(howMuch)
            pointsBasicArrayList.add(Self.createPointsBasicArrayList(points))
            Local frameIndex:Int = 0
            Local tempBasicArrayList:BasicArrayList
            Local pointBasicArrayList:BasicArrayList
            #jl2
            While frameIndex < howMuch
                tempBasicArrayList = BasicArrayList(pointsBasicArrayList.objectArray[frameIndex])
                pointBasicArrayList = Self.createListFromPoints(tempBasicArrayList, points, howMuch, type_)
                pointsBasicArrayList.add(pointBasicArrayList)
                frameIndex :+ 1
            Wend
            If (Not startFrame) Then
                pointsBasicArrayList.removeAt(0)
            End If
            Return pointsBasicArrayList
        Catch e:Exception
            Throw e
        End Try
        Return Null
    End Method
    

    Method createListFromPoints:BasicArrayList(tempBasicArrayList:BasicArrayList, points:Int[][], howMuch:Int, type_:VectorExplosionType)
        Local index:Int = 0
        Local pointBasicArrayList:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
        Local sectionBasicArrayList:BasicArrayList
        #jl3
        While index < points.Length
            sectionBasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
            #jl4
            While points[index][0] <> 1000
                sectionBasicArrayList.add(tempBasicArrayList.objectArray[index])
                index :+ 1
                If index >= points.Length Then
                    Exit jl4
                End If
            Wend
            sectionBasicArrayList = RandomTranslation_S.getInstance(sectionBasicArrayList, howMuch)
            If type_ = Self.ROTATION Then
                sectionBasicArrayList = Self.randomRotationFactory_VectorExplosionGenerator_t.getInstanceList(sectionBasicArrayList, howMuch)
            End If
            Local size:Int = sectionBasicArrayList.size()
            If 1 Then
                Local index2:Int = 0
                #jl5
                While index2 < size
                pointBasicArrayList.add(sectionBasicArrayList.objectArray[index2])
                    index2 :+ 1
                Wend
            End If
            If index >= points.Length Then
                Exit jl3
            ElseIf points[index][0] = 1000 Then
                pointBasicArrayList.add(tempBasicArrayList.objectArray[index])
                index :+ 1
            End If
        Wend
        Return pointBasicArrayList
    End Method
    

    Method createPointsBasicArrayList:BasicArrayList(points:Int[][])
        If points.Length = 0 Then
            Throw New Exception.jinit_Exception("Not Points Provided")
        End If
        Local firstPointBasicArrayList:BasicArrayList = New BasicArrayListS.jinit_BasicArrayListS(points.Length)
        Local pointFactory_l:PointFactory = PointFactory_S.getInstance()
        If 1 Then
            Local index:Int = 0
            #jl6
            While index < points.Length
            firstPointBasicArrayList.add(pointFactory_l.createXY(points[index][0], points[index][1]))
                index :+ 1
            Wend
        End If
        Return firstPointBasicArrayList
    End Method
End Type

Type VectorExplosionGenerator_S
    Global jinst:VectorExplosionGenerator_S
    Field instance:VectorExplosionGenerator

    Function jc:VectorExplosionGenerator_S()
        If jinst = Null Then
            jinst = New VectorExplosionGenerator_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New VectorExplosionGenerator.jinit_VectorExplosionGenerator()
    End Method
    

    Function getInstance:VectorExplosionGenerator()
        Return VectorExplosionGenerator_S.jc().instance
    End Function
End Type

