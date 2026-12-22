' Generated Code Do Not Modify
' package org.allbinary.animation
' juses GraphicsStrings ShapeTypeFactory PositionStrings PrimitiveIntUtil JSONObject BasicArrayListD BasicArrayList IllegalArgumentException JSONException Exception JSONArray ShapeType JMath Number JDouble StringMaker CommonSeps JSystem

Type SVGAsJSONSimpleLoader Extends JObject
    Field graphicsStrings_SVGAsJSONSimpleLoader_t:GraphicsStrings
    Field shapeTypeFactory_SVGAsJSONSimpleLoader_t:ShapeTypeFactory
    Field KEY_SVG_SVGAsJSONSimpleLoader:String
    Field KEY_X1_SVGAsJSONSimpleLoader:String
    Field KEY_Y1_SVGAsJSONSimpleLoader:String
    Field KEY_X2_SVGAsJSONSimpleLoader:String
    Field KEY_Y2_SVGAsJSONSimpleLoader:String
    Field KEY_CX_SVGAsJSONSimpleLoader:String
    Field KEY_CY_SVGAsJSONSimpleLoader:String
    Field KEY_R_SVGAsJSONSimpleLoader:String
    Field KEY_X_SVGAsJSONSimpleLoader:String
    Field KEY_Y_SVGAsJSONSimpleLoader:String
    Field ERROR_PARSE_SVG_JSON_SVGAsJSONSimpleLoader:String
    Field ERROR_MISSING_KEY_PREFIX_SVGAsJSONSimpleLoader:String
    Field ERROR_INVALID_NUMBER_PREFIX_SVGAsJSONSimpleLoader:String
    Field ERROR_EXPECTED_OBJECT_PREFIX_SVGAsJSONSimpleLoader:String
    Field EMPTY_POINTS_SVGAsJSONSimpleLoader:Int[][]
    Field SHAPE_SEPARATOR_SVGAsJSONSimpleLoader:Int[]
    Field CIRCLE_SEGMENTS_SVGAsJSONSimpleLoader:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_SVGAsJSONSimpleLoader()
        Self.graphicsStrings_SVGAsJSONSimpleLoader_t = GraphicsStrings_S.getInstance()
        Self.shapeTypeFactory_SVGAsJSONSimpleLoader_t = ShapeTypeFactory_S.getInstance()
        Self.KEY_SVG_SVGAsJSONSimpleLoader = "svg"
        Self.KEY_X1_SVGAsJSONSimpleLoader = "x1"
        Self.KEY_Y1_SVGAsJSONSimpleLoader = "y1"
        Self.KEY_X2_SVGAsJSONSimpleLoader = "x2"
        Self.KEY_Y2_SVGAsJSONSimpleLoader = "y2"
        Self.KEY_CX_SVGAsJSONSimpleLoader = "cx"
        Self.KEY_CY_SVGAsJSONSimpleLoader = "cy"
        Self.KEY_R_SVGAsJSONSimpleLoader = "r"
        Self.KEY_X_SVGAsJSONSimpleLoader = PositionStrings_S.getInstance().X
        Self.KEY_Y_SVGAsJSONSimpleLoader = PositionStrings_S.getInstance().Y
        Self.ERROR_PARSE_SVG_JSON_SVGAsJSONSimpleLoader = "Unable to parse SVG JSON"
        Self.ERROR_MISSING_KEY_PREFIX_SVGAsJSONSimpleLoader = "Missing key: "
        Self.ERROR_INVALID_NUMBER_PREFIX_SVGAsJSONSimpleLoader = "Invalid number for key: "
        Self.ERROR_EXPECTED_OBJECT_PREFIX_SVGAsJSONSimpleLoader = "Expected object for: "
        Self.EMPTY_POINTS_SVGAsJSONSimpleLoader = PrimitiveIntUtil_S.getTwoDimensionalArrayInstance()
        Self.SHAPE_SEPARATOR_SVGAsJSONSimpleLoader = [Int(1000), Int(1000)]
        Self.CIRCLE_SEGMENTS_SVGAsJSONSimpleLoader = 16
    End Method

    Method jinit_SVGAsJSONSimpleLoader:SVGAsJSONSimpleLoader()
        Self.jfields_SVGAsJSONSimpleLoader()
        Return Self
    End Method
    

    Method load:Int[][](svgAsJson:String)
        If svgAsJson = Null Then
            Return Self.EMPTY_POINTS_SVGAsJSONSimpleLoader
        End If
        Try
            Local root:JSONObject = New JSONObject.jinit_JSONObject(svgAsJson)
            Local svgValue:Object = root.opt(Self.KEY_SVG_SVGAsJSONSimpleLoader)
            Local svg:JSONObject = JSONObject(JR.iifO(svgValue = Null, root, Self.asObject(svgValue, Self.KEY_SVG_SVGAsJSONSimpleLoader)))
            Local pointVector:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
            Local objectArray:Object[] = svg.keysAsArray()
            Local size:Int = objectArray.Length
            If 1 Then
                Local index:Int = 0
                #jl1
                While index < size
                Local key:String = String(objectArray[index])
                Local value:Object = svg.opt(key)
                If (Self.shapeTypeFactory_SVGAsJSONSimpleLoader_t.KEY_LINE = key) Then
                    Self.addShapes(pointVector, value, Self.shapeTypeFactory_SVGAsJSONSimpleLoader_t.LINE)
                ElseIf Self.shapeTypeFactory_SVGAsJSONSimpleLoader_t.equals(key) Then
                    Self.addShapes(pointVector, value, Self.shapeTypeFactory_SVGAsJSONSimpleLoader_t.CIRCLE)
                ElseIf (Self.shapeTypeFactory_SVGAsJSONSimpleLoader_t.KEY_RECT = key) Or (Self.shapeTypeFactory_SVGAsJSONSimpleLoader_t.KEY_RECTANGLE = key) Then
                    Self.addShapes(pointVector, value, Self.shapeTypeFactory_SVGAsJSONSimpleLoader_t.RECTANGLE)
                End If
                    index :+ 1
                Wend
            End If
            Return Self.toPoints(pointVector)
        Catch e:JSONException
            Throw New IllegalArgumentException.jinit_IllegalArgumentException(Self.ERROR_PARSE_SVG_JSON_SVGAsJSONSimpleLoader, e)
        End Try
        Return Null
    End Method
    

    Method addShapes(pointVector:BasicArrayList, value:Object, shapeType_l:ShapeType)
        If (JSONArray(value) <> Null) Then
            Local array:JSONArray = JSONArray(value)
            Local size:Int = array.length()
            If 1 Then
                Local index:Int = 0
                #jl2
                While index < size
                Self.addShape(pointVector, array.opt(index), shapeType_l)
                    index :+ 1
                Wend
            End If
        Else
            Self.addShape(pointVector, value, shapeType_l)
        End If
    End Method
    

    Method addShape(pointVector:BasicArrayList, value:Object, shapeType_l:ShapeType)
        Local shape:JSONObject = Self.asObject(value, shapeType_l.getName())
        If shapeType_l = Self.shapeTypeFactory_SVGAsJSONSimpleLoader_t.LINE Then
            Self.addLine(pointVector, shape)
        ElseIf shapeType_l = Self.shapeTypeFactory_SVGAsJSONSimpleLoader_t.CIRCLE Then
            Self.addCircle(pointVector, shape)
        Else
            Self.addRectangle(pointVector, shape)
        End If
    End Method
    

    Method addLine(pointVector:BasicArrayList, line:JSONObject)
        Local jhaN72728:Int = Self.readInt(line, Self.KEY_X1_SVGAsJSONSimpleLoader); Self.addPoint(pointVector, jhaN72728, Self.readInt(line, Self.KEY_Y1_SVGAsJSONSimpleLoader))
        Local jhaN72814:Int = Self.readInt(line, Self.KEY_X2_SVGAsJSONSimpleLoader); Self.addPoint(pointVector, jhaN72814, Self.readInt(line, Self.KEY_Y2_SVGAsJSONSimpleLoader))
        Self.addSeparator(pointVector)
    End Method
    

    Method addCircle(pointVector:BasicArrayList, circle:JSONObject)
        Local cx:Int = Self.readInt(circle, Self.KEY_CX_SVGAsJSONSimpleLoader)
        Local cy:Int = Self.readInt(circle, Self.KEY_CY_SVGAsJSONSimpleLoader)
        Local radius:Int = Self.readInt(circle, Self.KEY_R_SVGAsJSONSimpleLoader)
        If 1 Then
            Local index:Int = 0
            #jl3
            While index <= Self.CIRCLE_SEGMENTS_SVGAsJSONSimpleLoader
            Local angle:Double = ((JMath_S.jc().PI_ * 2.0:Double) * Double(index)) / Double(Self.CIRCLE_SEGMENTS_SVGAsJSONSimpleLoader)
            Local x:Int = Int(JMath_S.round(Double(cx) + (JMath_S.cos(angle) * Double(radius))))
            Local y:Int = Int(JMath_S.round(Double(cy) + (JMath_S.sin(angle) * Double(radius))))
            Self.addPoint(pointVector, x, y)
                index :+ 1
            Wend
        End If
        Self.addSeparator(pointVector)
    End Method
    

    Method addRectangle(pointVector:BasicArrayList, rectangle:JSONObject)
        Local x:Int = Self.readInt(rectangle, Self.KEY_X_SVGAsJSONSimpleLoader, 0)
        Local y:Int = Self.readInt(rectangle, Self.KEY_Y_SVGAsJSONSimpleLoader, 0)
        Local width:Int = Self.readInt(rectangle, Self.graphicsStrings_SVGAsJSONSimpleLoader_t.WIDTH)
        Local height:Int = Self.readInt(rectangle, Self.graphicsStrings_SVGAsJSONSimpleLoader_t.HEIGHT)
        Self.addPoint(pointVector, x, y)
        Self.addPoint(pointVector, x + width, y)
        Self.addPoint(pointVector, x + width, y + height)
        Self.addPoint(pointVector, x, y + height)
        Self.addPoint(pointVector, x, y)
        Self.addSeparator(pointVector)
    End Method
    

    Method addPoint(pointVector:BasicArrayList, x:Int, y:Int)
        pointVector.add([Int(x), Int(y)])
    End Method
    

    Method addSeparator(pointVector:BasicArrayList)
        pointVector.add([Int(Self.SHAPE_SEPARATOR_SVGAsJSONSimpleLoader[0]), Int(Self.SHAPE_SEPARATOR_SVGAsJSONSimpleLoader[1])])
    End Method
    

    Method readInt:Int(anyType:JSONObject, key:String)
        Local value:Object = anyType.get(key)
        If value = Null Then
            Throw New IllegalArgumentException.jinit_IllegalArgumentException(Self.ERROR_MISSING_KEY_PREFIX_SVGAsJSONSimpleLoader + key)
        End If
        Return Self.toInt(value, key)
    End Method
    

    Method readInt:Int(anyType:JSONObject, key:String, defaultValue:Int)
        Try
            If anyType.has(key) Then
                Local value:Object = anyType.get(key)
                Return Self.toInt(value, key)
            End If
        Catch e:Exception
            e.printStackTrace()
        End Try
        Return defaultValue
    End Method
    

    Method toInt:Int(value:Object, key:String)
        If (Number(value) <> Null) Then
            Return Int(JMath_S.round((Number(value)).doubleValue()))
        End If
        If (String(value) <> Null) Then
            Return Int(JMath_S.round(JDouble_S.parseDouble(String(value))))
        End If
        Throw New IllegalArgumentException.jinit_IllegalArgumentException(Self.ERROR_INVALID_NUMBER_PREFIX_SVGAsJSONSimpleLoader + key)
    End Method
    

    Method asObject:JSONObject(value:Object, name:String)
        If (JSONObject(value) <> Null) Then
            Return JSONObject(value)
        End If
        Throw New IllegalArgumentException.jinit_IllegalArgumentException(Self.ERROR_EXPECTED_OBJECT_PREFIX_SVGAsJSONSimpleLoader + name)
    End Method
    

    Method toPoints:Int[][](pointVector:BasicArrayList)
        If pointVector.size() = 0 Then
            Return Self.EMPTY_POINTS_SVGAsJSONSimpleLoader
        End If
        Local points:Int[][] = JR.jnewArray2_Int(pointVector.size(), 2)
        If 1 Then
            Local index:Int = 0
            #jl4
            While index < pointVector.size()
            Local point:Int[] = Int[](pointVector.get(index))
            points[index] = point
                index :+ 1
            Wend
        End If
        Return points
    End Method
End Type

Type SVGAsJSONSimpleLoader_S
    Global jinst:SVGAsJSONSimpleLoader_S
    Field instance:SVGAsJSONSimpleLoader

    Function jc:SVGAsJSONSimpleLoader_S()
        If jinst = Null Then
            jinst = New SVGAsJSONSimpleLoader_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New SVGAsJSONSimpleLoader.jinit_SVGAsJSONSimpleLoader()
    End Method
    

    Function getInstance:SVGAsJSONSimpleLoader()
        Return SVGAsJSONSimpleLoader_S.jc().instance
    End Function
    

    Function main(args:String[])
        Local svgAsJson:String = (((((((("{~qsvg~q: {~n" + "    ~qrect~q: {~n") + "        ~qwidth~q: 20,~n") + "        ~qfill~q: ~q#008c00~q,~n") + "        ~qheight~q: 20~n") + "    },~n") + "    ~qxmlns~q: ~qhttp://www.w3.org/2000/svg~q,~n") + "    ~qwidth~q: 20,~n") + "    ~qheight~q: 20~n") + "}}~n"
        Local points:Int[][] = SVGAsJSONSimpleLoader_S.getInstance().load(svgAsJson)
        Local stringBuilder:StringMaker = New StringMaker.jinit_StringMaker()
        Local size:Int = points.Length
        If 1 Then
            Local index:Int = 0
            #jl5
            While index < size
            Local size2:Int = points[index].Length
            If 1 Then
                Local index2:Int = 0
                #jl6
                While index2 < size2
                stringBuilder.appendint(Int(points[index][index2]))
                stringBuilder.append(CommonSeps_S.getInstance().COMMA)
                    index2 :+ 1
                Wend
            End If
                index :+ 1
            Wend
        End If
        JR.out_println(stringBuilder.toString())
    End Function
End Type

