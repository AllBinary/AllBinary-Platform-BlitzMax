' Generated Code Do Not Modify
' package org.allbinary.animation
' juses LogUtil VectorAnimationUtil VectorInfo AngleFactory BasicArrayListS BasicArrayList PointFactory CommonStrings NullUtil Exception BasicGraphicsPipeline Angle

Type VectorRotationGenerator Extends JObject
    Field logUtil_t:LogUtil
    Field vectorAnimationUtil_VectorRotationGenerator_t:VectorAnimationUtil
    Field angleFactory_VectorRotationGenerator_t:AngleFactory

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_VectorRotationGenerator()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.vectorAnimationUtil_VectorRotationGenerator_t = VectorAnimationUtil_S.getInstance()
        Self.angleFactory_VectorRotationGenerator_t = AngleFactory_S.getInstance()
    End Method
    

    Method jinit_VectorRotationGenerator:VectorRotationGenerator()
        Self.jfields_VectorRotationGenerator()
        Return Self
    End Method
    

    Method getInstance:Int[][][](vectorRotationInfo:VectorInfo)
        Local jhaN68849:Int = vectorRotationInfo.getWidth(); Local jhaN68865:Int = vectorRotationInfo.getHeight(); Local jhaN68881:Int[][] = vectorRotationInfo.getPoints(); Return Self.getInstanceFrames(jhaN68849, jhaN68865, jhaN68881, vectorRotationInfo.getTotalFrames())
    End Method
    

    Method getInstanceFrames:Int[][][](width:Int, height:Int, points:Int[][], frames:Int)
        Try
            Local totalAngle:Int = Self.angleFactory_VectorRotationGenerator_t.TOTAL_ANGLE
            Local angleIncrement:Int = totalAngle / JR.nzI(frames)
            Local pointsBasicArrayList:BasicArrayList = New BasicArrayListS.jinit_BasicArrayListS(totalAngle / JR.nzI(angleIncrement))
            Local pointBasicArrayList:BasicArrayList = New BasicArrayListS.jinit_BasicArrayListS(points.Length)
            Local pointFactory_l:PointFactory = PointFactory_S.getInstance()
            Local size:Int = points.Length
            If 1 Then
                Local index:Int = 0
                #jl1
                While index < size
                pointBasicArrayList.add(pointFactory_l.createXY(points[index][0], points[index][1]))
                    index :+ 1
                Wend
            End If
            Local index:Int = 0
            #jl2
            While index < totalAngle
                pointsBasicArrayList.add(Self.getListAtAngle(width, height, pointBasicArrayList, Self.angleFactory_VectorRotationGenerator_t.getAt(index)))
                index :+ angleIncrement
            Wend
            Local newPoints:Int[][][] = Self.vectorAnimationUtil_VectorRotationGenerator_t.toAnimationArrayFromListOfPointListWithPointsPerFrame(pointsBasicArrayList, pointBasicArrayList.size())
            Return newPoints
        Catch e:Exception
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            Self.logUtil_t.put(commonStrings_l.EXCEPTION_t, Self, commonStrings_l.GET_INSTANCE, e)
            Return NullUtil_S.getInstance().NULL_INT_ARRAY_ARRAY_ARRAY
        End Try
        Return Null
    End Method
    

    Method getListAtAngle:BasicArrayList(width:Int, height:Int, pointBasicArrayList:BasicArrayList, angle_l:Angle)
        Local graphicsPipe:BasicGraphicsPipeline = New BasicGraphicsPipeline.jinit_BasicGraphicsPipeline(pointBasicArrayList)
        graphicsPipe.createMatrix()
        graphicsPipe.translate(-(width Sar 1), -(height Sar 1))
        graphicsPipe.rotateToAngle(angle_l)
        graphicsPipe.translate((width Sar 1), (height Sar 1))
        Return graphicsPipe.getMatrix()
    End Method
End Type

Type VectorRotationGenerator_S
    Global jinst:VectorRotationGenerator_S
    Field instance:VectorRotationGenerator

    Function jc:VectorRotationGenerator_S()
        If jinst = Null Then
            jinst = New VectorRotationGenerator_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New VectorRotationGenerator.jinit_VectorRotationGenerator()
    End Method
    

    Function getInstance:VectorRotationGenerator()
        Return VectorRotationGenerator_S.jc().instance
    End Function
End Type

