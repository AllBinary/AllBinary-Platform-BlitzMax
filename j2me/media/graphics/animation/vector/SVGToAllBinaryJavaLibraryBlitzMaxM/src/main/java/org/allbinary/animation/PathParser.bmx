' Generated Code Do Not Modify
' package org.allbinary.animation
' juses BasicArrayListD BasicArrayList StringBuffer FixedPoint JDouble PGUtil

Type PathParser Extends JObject

    Method jinit_PathParser:PathParser()
        Return Self
    End Method
End Type

Type PathParser_S
    Global jinst:PathParser_S

    Function jc:PathParser_S()
        If jinst = Null Then
            jinst = New PathParser_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function tokenize:String[](d:String)
        Local tokens:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
        Local sb:StringBuffer = New StringBuffer.jinit_StringBuffer()
        If 1 Then
            Local i:Int = 0
            #jl1
            While i < (d).Length
            Local c:Int = (d)[i]
            If ((((c = Asc(" ")) Or (c = Asc(","))) Or (c = 9)) Or (c = 10)) Or (c = 13) Then
                If sb.length() > 0 Then
                    tokens.add(sb.toString())
                    sb.setLength(0)
                End If
            ElseIf (((((((((c = Asc("M")) Or (c = Asc("m"))) Or (c = Asc("L"))) Or (c = Asc("l"))) Or (c = Asc("V"))) Or (c = Asc("v"))) Or (c = Asc("C"))) Or (c = Asc("c"))) Or (c = Asc("Z"))) Or (c = Asc("z")) Then
                If sb.length() > 0 Then
                    tokens.add(sb.toString())
                    sb.setLength(0)
                End If
                tokens.add(Chr(c))
            Else
                sb.append(Chr(c))
            End If
                i :+ 1
            Wend
        End If
        If sb.length() > 0 Then
            tokens.add(sb.toString())
        End If
        Local res:String[] = New String[tokens.size()]
        tokens.toArrayType(res)
        Return res
    End Function
    

    Function parsePath:Int(d:String, outX:Int[], outY:Int[], maxPoints:Int)
        Local tokens:String[] = PathParser_S.tokenize(d)
        Local count:Int[] = [Int(0)]
        Local fixedPoint_l:FixedPoint = FixedPoint_S.getInstance()
        Local curX:Int = 0
        Local curY:Int = 0
        Local startX:Int = 0
        Local startY:Int = 0
        Local idx:Int = 0
        #jl2
        While idx < tokens.Length
            Local tok:String = String(JR.agetO(tokens, JR.postAddI(idx, 1)))
            Local cmd:Int = (tok)[0]
            If (cmd = Asc("M")) Or (cmd = Asc("m")) Then
                Local x:Int = fixedPoint_l.toFixed(JDouble_S.parseDouble(String(JR.agetO(tokens, JR.postAddI(idx, 1)))))
                Local y:Int = fixedPoint_l.toFixed(JDouble_S.parseDouble(String(JR.agetO(tokens, JR.postAddI(idx, 1)))))
                If cmd = Asc("m") Then
                    x :+ curX
                    y :+ curY
                End If
                curX = x
                curY = y
                startX = x
                startY = y
                outX[count[0]] = curX
                outY[count[0]] = curY
                count[0] :+ 1
            ElseIf (cmd = Asc("L")) Or (cmd = Asc("l")) Then
                Local x:Int = fixedPoint_l.toFixed(JDouble_S.parseDouble(String(JR.agetO(tokens, JR.postAddI(idx, 1)))))
                Local y:Int = fixedPoint_l.toFixed(JDouble_S.parseDouble(String(JR.agetO(tokens, JR.postAddI(idx, 1)))))
                If cmd = Asc("l") Then
                    x :+ curX
                    y :+ curY
                End If
                curX = x
                curY = y
                outX[count[0]] = curX
                outY[count[0]] = curY
                count[0] :+ 1
            ElseIf (cmd = Asc("V")) Or (cmd = Asc("v")) Then
                Local y:Int = fixedPoint_l.toFixed(JDouble_S.parseDouble(String(JR.agetO(tokens, JR.postAddI(idx, 1)))))
                If cmd = Asc("v") Then
                    y :+ curY
                End If
                curY = y
                outX[count[0]] = curX
                outY[count[0]] = curY
                count[0] :+ 1
            ElseIf (cmd = Asc("C")) Or (cmd = Asc("c")) Then
                Local x1:Int = fixedPoint_l.toFixed(JDouble_S.parseDouble(String(JR.agetO(tokens, JR.postAddI(idx, 1)))))
                Local y1:Int = fixedPoint_l.toFixed(JDouble_S.parseDouble(String(JR.agetO(tokens, JR.postAddI(idx, 1)))))
                Local x2:Int = fixedPoint_l.toFixed(JDouble_S.parseDouble(String(JR.agetO(tokens, JR.postAddI(idx, 1)))))
                Local y2:Int = fixedPoint_l.toFixed(JDouble_S.parseDouble(String(JR.agetO(tokens, JR.postAddI(idx, 1)))))
                Local x3:Int = fixedPoint_l.toFixed(JDouble_S.parseDouble(String(JR.agetO(tokens, JR.postAddI(idx, 1)))))
                Local y3:Int = fixedPoint_l.toFixed(JDouble_S.parseDouble(String(JR.agetO(tokens, JR.postAddI(idx, 1)))))
                If cmd = Asc("c") Then
                    x1 :+ curX
                    y1 :+ curY
                    x2 :+ curX
                    y2 :+ curY
                    x3 :+ curX
                    y3 :+ curY
                End If
                PGUtil_S.getInstance().flattenCubicBezier(curX, curY, x1, y1, x2, y2, x3, y3, outX, outY, count, maxPoints)
                curX = x3
                curY = y3
            ElseIf (cmd = Asc("Z")) Or (cmd = Asc("z")) Then
                curX = startX
                curY = startY
                outX[count[0]] = curX
                outY[count[0]] = curY
                count[0] :+ 1
            End If
            #jl3
            While (idx < tokens.Length) And (Not PathParser_S.isCommand(tokens[idx]))
                If (((cmd = Asc("M")) Or (cmd = Asc("m"))) Or (cmd = Asc("L"))) Or (cmd = Asc("l")) Then
                    Local x:Int = fixedPoint_l.toFixed(JDouble_S.parseDouble(String(JR.agetO(tokens, JR.postAddI(idx, 1)))))
                    Local y:Int = fixedPoint_l.toFixed(JDouble_S.parseDouble(String(JR.agetO(tokens, JR.postAddI(idx, 1)))))
                    If (cmd = Asc("m")) Or (cmd = Asc("l")) Then
                        x :+ curX
                        y :+ curY
                    End If
                    curX = x
                    curY = y
                    outX[count[0]] = curX
                    outY[count[0]] = curY
                    count[0] :+ 1
                ElseIf (cmd = Asc("V")) Or (cmd = Asc("v")) Then
                    Local y:Int = fixedPoint_l.toFixed(JDouble_S.parseDouble(String(JR.agetO(tokens, JR.postAddI(idx, 1)))))
                    If cmd = Asc("v") Then
                        y :+ curY
                    End If
                    curY = y
                    outX[count[0]] = curX
                    outY[count[0]] = curY
                    count[0] :+ 1
                End If
            Wend
        Wend
        Return count[0]
    End Function
    

    Function isCommand:Int(tok:String)
        Local c:Int = (tok)[0]
        Return (JR.indexOf("MmLlVvCcZz", Chr(c)) >= 0)
    End Function
End Type

