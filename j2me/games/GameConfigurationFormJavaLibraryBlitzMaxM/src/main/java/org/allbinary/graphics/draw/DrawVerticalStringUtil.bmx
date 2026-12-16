' Generated Code Do Not Modify
' package org.allbinary.graphics.draw
' juses StringUtil Anchor NullUtil OpenGLFeatureUtil Font J2MEUtil AndroidUtil Graphics PreLogUtil StringMaker Exception

Type DrawVerticalStringUtil Extends JObject
    Field EMPTY_STRING_DrawVerticalStringUtil:String
    Field anchor_DrawVerticalStringUtil:Int
    Field charHeight_DrawVerticalStringUtil:Int
    Field offsetY_DrawVerticalStringUtil:Int
    Field offsetXArray_DrawVerticalStringUtil:Int[]

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_DrawVerticalStringUtil()
        Self.EMPTY_STRING_DrawVerticalStringUtil = StringUtil_S.getInstance().EMPTY_STRING
        Self.anchor_DrawVerticalStringUtil = Anchor_S.jc().TOP_LEFT
        Self.offsetXArray_DrawVerticalStringUtil = NullUtil_S.getInstance().NULL_INT_ARRAY
    End Method

    Method jinit_DrawVerticalStringUtil:DrawVerticalStringUtil()
        Self.jfields_DrawVerticalStringUtil()
        Return Self
    End Method
    

    Method updateMeasurement(graphics_l:Graphics, string__l:String)
        Local openGLFeatureUtil_l:OpenGLFeatureUtil = OpenGLFeatureUtil_S.getInstance()
        Local font_l:Font = graphics_l.getFont()
        Self.charHeight_DrawVerticalStringUtil = font_l.getHeight()
        Self.offsetY_DrawVerticalStringUtil = 0
        If J2MEUtil_S.isHTML() Then
            Self.charHeight_DrawVerticalStringUtil :+ 1
        ElseIf openGLFeatureUtil_l.isAnyThreed() Then
            Self.charHeight_DrawVerticalStringUtil :+ 2
            If AndroidUtil_S.isAndroid() Then
            Else
                Self.offsetY_DrawVerticalStringUtil = 2 + ((Self.charHeight_DrawVerticalStringUtil * 2) / 3)
            End If
        End If
        Local size:Int = (string__l).Length
        Local aChar:Int = 0
        Local offsetXArray:Int[] = New Int[size]
        If 1 Then
            Local index:Int = size - 1
            #jl1
            While index >= 0
            aChar = (string__l)[index]
            If openGLFeatureUtil_l.isAnyThreed() Then
                offsetXArray[index] = font_l.charWidth(aChar) / 2
            End If
                index :- 1
            Wend
        End If
        Self.offsetXArray_DrawVerticalStringUtil = offsetXArray
    End Method
    

    Method paintVerticle(graphics_l:Graphics, string__l:String, x:Int, y:Int, anchor_l:Int)
        Local size:Int = (string__l).Length
        Local aChar:Int = 0
        If 1 Then
            Local index:Int = size - 1
            #jl2
            While index >= 0
            aChar = (string__l)[index]
            graphics_l.drawChar(aChar, x + Self.offsetXArray_DrawVerticalStringUtil[index], (y + (Self.charHeight_DrawVerticalStringUtil * index)) + Self.offsetY_DrawVerticalStringUtil, anchor_l)
                index :- 1
            Wend
        End If
    End Method
    

    Method drawCenterString(graphics_l:Graphics, string__l:String, offset:Int, length:Int, x:Int, y:Int)
        Local width:Int = (graphics_l.getFont().substringWidth(string__l, offset, length) Sar 1)
        Try
            graphics_l.drawSubstring(string__l, offset, length, x - width, y, Self.anchor_DrawVerticalStringUtil)
        Catch e:Exception
            PreLogUtil_S.put(New StringMaker.jinit_StringMaker().append("Exception: stringLength: ").appendint((string__l).Length).append(" offset: ").appendint(offset).append(" currentLength: ").appendint(length).toString(), Self, "drawCenterString")
        End Try
    End Method
    

    Method drawCenterStrings(graphics_l:Graphics, stringArray:String[], maxWidth:Int, x:Int, y:Int)
        Local extraLines:Int = 0
        If 1 Then
            Local index:Int = 0
            #jl3
            While index < stringArray.Length
            Local string__l:String = stringArray[index]
            If string__l <> Self.EMPTY_STRING_DrawVerticalStringUtil Then
                Local width:Int = graphics_l.getFont().stringWidth(string__l)
                Local minTotalLines:Int = 1
                If width > maxWidth Then
                    minTotalLines = (width / JR.nzI(maxWidth)) + 1
                End If
                Local linePortion:Int = (string__l).Length / JR.nzI(minTotalLines)
                Local offset:Int = 0
                Local currentLength:Int = linePortion
                Local size:Int = (string__l).Length
                #jl4
                While offset < size
                    If (offset + currentLength) > size Then
                        currentLength = size - offset
                    End If
                    If (offset + currentLength) <> size Then
                        #jl5
                        While (currentLength > 0) And ((stringArray[index])[offset + currentLength] <> Asc(" "))
                            currentLength :- 1
                        Wend
                        If currentLength <= 4 Then
                            currentLength = linePortion
                        End If
                    End If
                    Self.drawCenterString(graphics_l, string__l, offset, currentLength, x, y + ((index + JR.postAddI(extraLines, 1)) * Self.charHeight_DrawVerticalStringUtil))
                    offset = offset + currentLength
                    currentLength = linePortion
                Wend
                extraLines :- 1
            End If
                index :+ 1
            Wend
        End If
    End Method
End Type

Type DrawVerticalStringUtil_S
    Global jinst:DrawVerticalStringUtil_S
    Field instance:DrawVerticalStringUtil

    Function jc:DrawVerticalStringUtil_S()
        If jinst = Null Then
            jinst = New DrawVerticalStringUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New DrawVerticalStringUtil.jinit_DrawVerticalStringUtil()
    End Method
    

    Function getInstance:DrawVerticalStringUtil()
        Return DrawVerticalStringUtil_S.jc().instance
    End Function
End Type

