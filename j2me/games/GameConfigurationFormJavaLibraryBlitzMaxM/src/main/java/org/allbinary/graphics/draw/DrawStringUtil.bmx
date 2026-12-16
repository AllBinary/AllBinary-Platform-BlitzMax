' Generated Code Do Not Modify
' package org.allbinary.graphics.draw
' juses StringUtil Anchor PreLogUtil StringMaker Exception Graphics

Type DrawStringUtil Extends JObject
    Field EMPTY_STRING_DrawStringUtil:String
    Field anchor_DrawStringUtil:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_DrawStringUtil()
        Self.EMPTY_STRING_DrawStringUtil = StringUtil_S.getInstance().EMPTY_STRING
        Self.anchor_DrawStringUtil = Anchor_S.jc().TOP_LEFT
    End Method

    Method jinit_DrawStringUtil:DrawStringUtil()
        Self.jfields_DrawStringUtil()
        Return Self
    End Method
    

    Method drawCenterString(graphics_l:Graphics, string__l:String, offset:Int, length:Int, x:Int, y:Int)
        Local width:Int = (graphics_l.getFont().substringWidth(string__l, offset, length) Sar 1)
        Try
            graphics_l.drawSubstring(string__l, offset, length, x - width, y, Self.anchor_DrawStringUtil)
        Catch e:Exception
            PreLogUtil_S.put(New StringMaker.jinit_StringMaker().append("Exception: stringLength: ").appendint((string__l).Length).append(" offset: ").appendint(offset).append(" currentLength: ").appendint(length).toString(), Self, "drawCenterString")
        End Try
    End Method
    

    Method drawCenterStrings(graphics_l:Graphics, stringArray:String[], maxWidth:Int, charHeight:Int, x:Int, y:Int)
        Local extraLines:Int = 0
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < stringArray.Length
            Local string__l:String = stringArray[index]
            If string__l <> Self.EMPTY_STRING_DrawStringUtil Then
                Local width:Int = graphics_l.getFont().stringWidth(string__l)
                Local minTotalLines:Int = 1
                If width > maxWidth Then
                    minTotalLines = (width / JR.nzI(maxWidth)) + 1
                End If
                Local linePortion:Int = (string__l).Length / JR.nzI(minTotalLines)
                Local offset:Int = 0
                Local currentLength:Int = linePortion
                Local size:Int = (string__l).Length
                #jl2
                While offset < size
                    If (offset + currentLength) > size Then
                        currentLength = size - offset
                    End If
                    If (offset + currentLength) <> size Then
                        #jl3
                        While (currentLength > 0) And ((stringArray[index])[offset + currentLength] <> Asc(" "))
                            currentLength :- 1
                        Wend
                        If currentLength <= 4 Then
                            currentLength = linePortion
                        End If
                    End If
                    Self.drawCenterString(graphics_l, string__l, offset, currentLength, x, y + ((index + JR.postAddI(extraLines, 1)) * charHeight))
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

Type DrawStringUtil_S
    Global jinst:DrawStringUtil_S
    Field instance:DrawStringUtil

    Function jc:DrawStringUtil_S()
        If jinst = Null Then
            jinst = New DrawStringUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New DrawStringUtil.jinit_DrawStringUtil()
    End Method
    

    Function getInstance:DrawStringUtil()
        Return DrawStringUtil_S.jc().instance
    End Function
End Type

