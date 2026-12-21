' Generated Code Do Not Modify
' package org.allbinary.animation
' juses PathParser FixedPoint

Type PolygonRasterizer Extends JObject

    Method jinit_PolygonRasterizer:PolygonRasterizer()
        Return Self
    End Method
    

    Method getPixelBuffer:Int[](svgPath:String, pathX:Int[], pathY:Int[], pixelBuffer:Int[], width:Int, height:Int)
        Local pointCount:Int = PathParser_S.parsePath(svgPath, pathX, pathY, pathX.Length)
        If 1 Then
            Local i:Int = 0
            #jl1
            While i < pixelBuffer.Length
            pixelBuffer[i] = $FFFFFFFF
                i :+ 1
            Wend
        End If
        PolygonRasterizer_S.getInstance().fillPolygon(pathX, pathY, pointCount, pixelBuffer, width, height, $FFFF00FF)
        Return pixelBuffer
    End Method
    

    Method fillPolygon(polyX:Int[], polyY:Int[], numPoints:Int, buffer:Int[], width:Int, height:Int, colorRGB:Int)
        If numPoints < 3 Then
            Return
        End If
        Local fixedPoint_l:FixedPoint = FixedPoint_S.getInstance()
        Local x:Int[] = New Int[numPoints]
        Local y:Int[] = New Int[numPoints]
        Local minY:Int = height
        Local maxY:Int = 0
        If 1 Then
            Local i:Int = 0
            #jl2
            While i < numPoints
            x[i] = fixedPoint_l.toInt(polyX[i])
            y[i] = fixedPoint_l.toInt(polyY[i])
            If y[i] < minY Then
                minY = y[i]
            End If
            If y[i] > maxY Then
                maxY = y[i]
            End If
                i :+ 1
            Wend
        End If
        If minY < 0 Then
            minY = 0
        End If
        If maxY >= height Then
            maxY = height - 1
        End If
        Local scanlineX:Int[] = New Int[numPoints]
        If 1 Then
            Local scanY:Int = minY
            #jl3
            While scanY <= maxY
            Local intersectCount:Int = 0
            If 1 Then
                Local i:Int = 0
                #jl4
                While i < numPoints
                Local next_:Int = (i + 1) Mod JR.nzI(numPoints)
                Local x1:Int = x[i]
                Local y1:Int = y[i]
                Local x2:Int = x[next_]
                Local y2:Int = y[next_]
                If ((y1 < scanY) And (y2 >= scanY)) Or ((y2 < scanY) And (y1 >= scanY)) Then
                    If y2 <> y1 Then
                        Local interX:Int = x1 + (((scanY - y1) * (x2 - x1)) / JR.nzI((y2 - y1)))
                        JR.ptrI(scanlineX, JR.postAddI(intersectCount, 1))[0] = interX
                    End If
                End If
                    i :+ 1
                Wend
            End If
            If 1 Then
                Local i:Int = 0
                #jl5
                While i < (intersectCount - 1)
                If 1 Then
                    Local j:Int = i + 1
                    #jl6
                    While j < intersectCount
                    If scanlineX[i] > scanlineX[j] Then
                        Local temp:Int = scanlineX[i]
                        scanlineX[i] = scanlineX[j]
                        scanlineX[j] = temp
                    End If
                        j :+ 1
                    Wend
                End If
                    i :+ 1
                Wend
            End If
            If 1 Then
                Local i:Int = 0
                #jl7
                While i < intersectCount
                If (i + 1) >= intersectCount Then
                    Exit jl7
                End If
                Local startX:Int = scanlineX[i]
                Local endX:Int = scanlineX[i + 1]
                If startX < 0 Then
                    startX = 0
                End If
                If endX >= width Then
                    endX = width - 1
                End If
                Local rowOffset:Int = scanY * width
                If 1 Then
                    Local pixelX:Int = startX
                    #jl8
                    While pixelX <= endX
                    buffer[rowOffset + pixelX] = colorRGB
                        pixelX :+ 1
                    Wend
                End If
                    i :+ 2
                Wend
            End If
                scanY :+ 1
            Wend
        End If
    End Method
    

    Method main(args:String[])
        Local width:Int = 100
        Local height:Int = 100
        Local pathX:Int[] = New Int[200]
        Local pathY:Int[] = New Int[200]
        Local pixelBuffer:Int[] = New Int[width * height]
        Local svgPath:String = "M 32.139812,81.554575 14.450128,74.294372 V 50.000034 25.705697 l 17.73231,-7.268329 C 41.935209,14.439788 49.953112,11.168898 50,11.168723 c 0.04689,-1.74e-4 8.064791,3.270238 17.817562,7.267583 l 17.73231,7.267899 V 50 74.295795 l -17.73231,7.2679 c -9.752771,3.997344 -17.789855,7.264116 -17.860188,7.259492 -0.07033,-0.0046 -8.088235,-3.275499 -17.817562,-7.268612 z"
        PolygonRasterizer_S.getInstance().getPixelBuffer(svgPath, pathX, pathY, pixelBuffer, width, height)
    End Method
End Type

Type PolygonRasterizer_S
    Global jinst:PolygonRasterizer_S
    Field instance:PolygonRasterizer

    Function jc:PolygonRasterizer_S()
        If jinst = Null Then
            jinst = New PolygonRasterizer_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New PolygonRasterizer.jinit_PolygonRasterizer()
    End Method
    

    Function getInstance:PolygonRasterizer()
        Return PolygonRasterizer_S.jc().instance
    End Function
End Type

