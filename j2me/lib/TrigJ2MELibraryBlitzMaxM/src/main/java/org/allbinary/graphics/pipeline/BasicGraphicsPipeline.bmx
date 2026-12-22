' Generated Code Do Not Modify
' package org.allbinary.graphics.pipeline
' juses BasicArrayList BasicArrayListD PointFactory GPoint Exception Angle NoDecimalTrigTable

Type BasicGraphicsPipeline Extends JObject
    Field pointBasicArrayList:BasicArrayList
    Field noDecimalTrigTable_BasicGraphicsPipeline_t:NoDecimalTrigTable

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BasicGraphicsPipeline()
        Self.noDecimalTrigTable_BasicGraphicsPipeline_t = NoDecimalTrigTable_S.getInstance()
    End Method
    

    Method jinit_BasicGraphicsPipeline:BasicGraphicsPipeline(points:BasicArrayList)
        Self.jfields_BasicGraphicsPipeline()
        Self.pointBasicArrayList = points
        Return Self
    End Method
    

    Method setInitMatrix(points:BasicArrayList)
        Self.pointBasicArrayList = points
    End Method
    

    Method createMatrix()
    End Method
    

    Method translate(x:Int, y:Int)
        Local newBasicArrayList:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
        Local size:Int = Self.pointBasicArrayList.size()
        Local pointFactory_l:PointFactory = PointFactory_S.getInstance()
        Local secondPoint:GPoint
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            secondPoint = GPoint(Self.pointBasicArrayList.objectArray[index])
            If secondPoint.getX() <> 1000 Then
                Local jhaN67369:Int = secondPoint.getX() + x; newBasicArrayList.add(pointFactory_l.createXY(jhaN67369, secondPoint.getY() + y))
            Else
                newBasicArrayList.add(secondPoint)
            End If
                index :+ 1
            Wend
        End If
        Self.pointBasicArrayList = newBasicArrayList
    End Method
    

    Method rotateToAngle(angle_l:Angle)
        Self.rotate(angle_l.getValue())
    End Method
    

    Method rotate(angle_l:Int)
        Local newBasicArrayList:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
        Local secondPoint:GPoint
        Local y:Long = 0:Long
        Local secondX:Long = 0:Long
        Local secondY:Long = 0:Long
        Local point:GPoint
        Local pointFactory_l:PointFactory = PointFactory_S.getInstance()
        Local size:Int = Self.pointBasicArrayList.size()
        Local sin:Long = 0:Long
        Local cos:Long = 0:Long
        If 1 Then
            Local index:Int = 0
            #jl2
            While index < size
            secondPoint = GPoint(Self.pointBasicArrayList.objectArray[index])
            If secondPoint.getX() <> 1000 Then
                sin = Self.noDecimalTrigTable_BasicGraphicsPipeline_t.sin(angle_l)
                cos = Self.noDecimalTrigTable_BasicGraphicsPipeline_t.cos(angle_l)
                y = Long(secondPoint.getY()) * sin
                secondX = (Long(secondPoint.getX()) * cos) - y
                secondY = (Long(secondPoint.getX()) * sin) + (Long(secondPoint.getY()) * cos)
                point = pointFactory_l.createXY(Int(secondX) / 10000, Int(secondY) / 10000)
                newBasicArrayList.add(point)
            Else
                newBasicArrayList.add(secondPoint)
            End If
                index :+ 1
            Wend
        End If
        Self.pointBasicArrayList = newBasicArrayList
    End Method
    

    Method mirror(width:Int)
        Local pointFactory_l:PointFactory = PointFactory_S.getInstance()
        Local halfWidth:Int = (width Sar 1)
        Local newBasicArrayList:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
        Local secondPoint:GPoint
        Local newX:Int = 0
        Local point:GPoint
        Local size:Int = Self.pointBasicArrayList.size()
        If 1 Then
            Local index:Int = 0
            #jl3
            While index < size
            secondPoint = GPoint(Self.pointBasicArrayList.objectArray[index])
            If secondPoint.getX() <> 1000 Then
                newX = 0
                If secondPoint.getX() > halfWidth Then
                    newX = halfWidth - (secondPoint.getX() - halfWidth)
                Else
                    newX = halfWidth + (halfWidth - secondPoint.getX())
                End If
                point = pointFactory_l.createXY(newX, secondPoint.getY())
                newBasicArrayList.add(point)
            Else
                newBasicArrayList.add(secondPoint)
            End If
                index :+ 1
            Wend
        End If
        Self.pointBasicArrayList = newBasicArrayList
    End Method
    

    Method getMatrix:BasicArrayList()
        Return Self.pointBasicArrayList
    End Method
End Type

Type BasicGraphicsPipeline_S
    Global jinst:BasicGraphicsPipeline_S

    Function jc:BasicGraphicsPipeline_S()
        If jinst = Null Then
            jinst = New BasicGraphicsPipeline_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

