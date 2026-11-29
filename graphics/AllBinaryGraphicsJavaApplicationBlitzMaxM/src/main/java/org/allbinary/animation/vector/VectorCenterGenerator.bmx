' Generated Code Do Not Modify
' package org.allbinary.animation.vector
' juses LogUtil CommonStrings JInteger GraphicItemInterface LinesGraphicItem CommonLabels StringMaker HashMap Exception BasicArrayList Points GPoint BasicGraphicsPipeline

Type VectorCenterGenerator Extends JObject
    Field logUtil_t:LogUtil
    Field commonStrings_VectorCenterGenerator_t:CommonStrings
    Field minX:Int
    Field minY:Int
    Field maxX:Int
    Field maxY:Int
    Field dx_VectorCenterGenerator:Int
    Field dy_VectorCenterGenerator:Int
    Field width_VectorCenterGenerator:Int
    Field height_VectorCenterGenerator:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_VectorCenterGenerator()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_VectorCenterGenerator_t = CommonStrings_S.getInstance()
        Self.minX = JInteger_S.jc().MAX_VALUE
        Self.minY = JInteger_S.jc().MAX_VALUE
        Self.maxX = JInteger_S.jc().MIN_VALUE
        Self.maxY = JInteger_S.jc().MIN_VALUE
        Self.dx_VectorCenterGenerator = 0
        Self.dy_VectorCenterGenerator = 0
    End Method
    

    Method jinit_VectorCenterGenerator:VectorCenterGenerator()
        Self.jfields_VectorCenterGenerator()
        Return Self
    End Method
    

    Method calculate(hashMap_l:HashMap)
        Local graphicItemArray:Object[] = hashMap_l.keySet().toArray()
        Local size:Int = graphicItemArray.Length
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            Local item:GraphicItemInterface = GraphicItemInterface(hashMap_l.get(graphicItemArray[index]))
            If item.getName() = LinesGraphicItem_S.getStaticName() Then
                Self.getInstance(item.getPointsInterface().getPoints())
            End If
                index :+ 1
            Wend
        End If
        Self.logUtil_t.putF((((((("minX: " + String(Self.minX)) + " minY: ") + String(Self.minY)) + " maxX: ") + String(Self.maxX)) + " maxY: ") + String(Self.maxY), Self, Self.commonStrings_VectorCenterGenerator_t.GET_INSTANCE)
        Self.setWidth(Self.maxX - Self.minX)
        Self.setHeight(Self.maxY - Self.minY)
        Local max:Int = Self.getWidth()
        If Self.getHeight() > max Then
            max = Self.getHeight()
        End If
        Local middle:Int = max / 2
        Local commonLabels_l:CommonLabels = CommonLabels_S.getInstance()
        Local s:String = New StringMaker.jinit_StringMaker().append(commonLabels_l.WIDTH_LABEL).appendint(Self.getWidth()).append(commonLabels_l.HEIGHT_LABEL).appendint(Self.getHeight()).append(" max: ").appendint(max).append(" middle: ").appendint(middle).toString()
        Self.logUtil_t.putF(s, Self, Self.commonStrings_VectorCenterGenerator_t.GET_INSTANCE)
        Local currentMiddleX:Int = Self.minX + (Self.getWidth() / 2)
        Local currentMiddleY:Int = Self.minY + (Self.getHeight() / 2)
        Self.dx_VectorCenterGenerator = middle - currentMiddleX
        Self.dy_VectorCenterGenerator = middle - currentMiddleY
    End Method
    

    Method transform(hashMap_l:HashMap)
        Self.calculate(hashMap_l)
        Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append(" dx: ").appendint(Self.dx_VectorCenterGenerator).append(" dy: ").appendint(Self.dy_VectorCenterGenerator).toString(), Self, Self.commonStrings_VectorCenterGenerator_t.GET_INSTANCE)
        Local graphicItemArray:Object[] = hashMap_l.keySet().toArray()
        Local size:Int = graphicItemArray.Length
        If 1 Then
            Local index:Int = 0
            #jl2
            While index < size
            Local item:GraphicItemInterface = GraphicItemInterface(hashMap_l.get(graphicItemArray[index]))
            Local list:BasicArrayList = VectorCenterGenerator_S.translate(item.getPointsInterface().getPoints(), Self.dx_VectorCenterGenerator, Self.dy_VectorCenterGenerator)
            Local newPoints:Points = New Points.jinit_Points()
            newPoints.addPoints(list)
            item.setPointsInterface(newPoints)
                index :+ 1
            Wend
        End If
    End Method
    

    Method getInstance(pointVector:BasicArrayList)
        Try
            Local size:Int = pointVector.size()
            If 1 Then
                Local index:Int = 0
                #jl3
                While index < size
                Local point:GPoint = GPoint(pointVector.get(index))
                If point.getX() < Self.minX Then
                    Self.minX = point.getX()
                End If
                If point.getX() > Self.maxX Then
                    Self.maxX = point.getX()
                End If
                If point.getY() < Self.minY Then
                    Self.minY = point.getY()
                End If
                If point.getY() > Self.maxY Then
                    Self.maxY = point.getY()
                End If
                    index :+ 1
                Wend
            End If
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_VectorCenterGenerator_t.EXCEPTION, Self, Self.commonStrings_VectorCenterGenerator_t.GET_INSTANCE, e)
            Throw e
        End Try
    End Method
    

    Method getWidth:Int()
        Return Self.width_VectorCenterGenerator
    End Method
    

    Method setWidth(width:Int)
        Self.width_VectorCenterGenerator = width
    End Method
    

    Method getHeight:Int()
        Return Self.height_VectorCenterGenerator
    End Method
    

    Method setHeight(height:Int)
        Self.height_VectorCenterGenerator = height
    End Method
End Type

Type VectorCenterGenerator_S
    Global jinst:VectorCenterGenerator_S

    Function jc:VectorCenterGenerator_S()
        If jinst = Null Then
            jinst = New VectorCenterGenerator_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function translate:BasicArrayList(list:BasicArrayList, x:Int, y:Int)
        Local graphicsPipe:BasicGraphicsPipeline = New BasicGraphicsPipeline.jinit_BasicGraphicsPipeline(list)
        graphicsPipe.createMatrix()
        graphicsPipe.translate(x, y)
        Return graphicsPipe.getMatrix()
    End Function
End Type

