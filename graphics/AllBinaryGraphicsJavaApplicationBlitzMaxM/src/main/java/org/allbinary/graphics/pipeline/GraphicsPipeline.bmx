' Generated Code Do Not Modify
' package org.allbinary.graphics.pipeline
' juses BasicGraphicsPipeline BasicArrayList BasicArrayListD GPoint JMath PointFactory Exception

Type GraphicsPipeline Extends BasicGraphicsPipeline
    

    Method jinit_GraphicsPipeline:GraphicsPipeline(points:BasicArrayList)
        Self.jinit_BasicGraphicsPipeline(points)
        Return Self
    End Method
    

    Method rotateTheta(aTheta:Double)
        Local newVector:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
        Local size:Int = Self.pointBasicArrayList.size()
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            Local secondPoint:GPoint = GPoint(Self.pointBasicArrayList.get(index))
            Local secondX:Double = (Double(secondPoint.getX()) * JMath_S.cos(aTheta)) - (Double(secondPoint.getY()) * JMath_S.sin(aTheta))
            Local secondY:Double = (Double(secondPoint.getX()) * JMath_S.sin(aTheta)) + (Double(secondPoint.getY()) * JMath_S.cos(aTheta))
            Local point:GPoint = PointFactory_S.getInstance().createXY((JR.d2i(secondX)), (JR.d2i(secondY)))
            newVector.add(point)
                index :+ 1
            Wend
        End If
        Self.pointBasicArrayList = newVector
    End Method
End Type

Type GraphicsPipeline_S
    Global jinst:GraphicsPipeline_S

    Function jc:GraphicsPipeline_S()
        If jinst = Null Then
            jinst = New GraphicsPipeline_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

