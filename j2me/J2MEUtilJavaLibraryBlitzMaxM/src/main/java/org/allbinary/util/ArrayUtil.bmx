' Generated Code Do Not Modify
' package org.allbinary.util
' juses MathUtil JSystem StringMaker CommonSeps StringUtil

Type ArrayUtil Extends JObject
    Field mathUtil_ArrayUtil_t:MathUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ArrayUtil()
        Self.mathUtil_ArrayUtil_t = MathUtil_S.getInstance()
    End Method

    Method jinit_ArrayUtil:ArrayUtil()
        Self.jfields_ArrayUtil()
        Return Self
    End Method
    

    Method copyOf:Object[](original:Object[], newLength:Int)
        Return Self.copyOfType(original, newLength, JR.className(original))
    End Method
    

    Method copyOfType:Object[](original:Object[], newLength:Int, newType:String)
        Local copy:Object[] = New Object[newLength]
        JSystem_S.arraycopy(original, 0, copy, 0, Self.mathUtil_ArrayUtil_t.min(original.Length, newLength))
        Return copy
    End Method
    

    Method copyOfbyte:Int[](original:Int[], newLength:Int)
        Local copy:Int[] = New Int[newLength]
        JSystem_S.arraycopy(original, 0, copy, 0, Self.mathUtil_ArrayUtil_t.min(original.Length, newLength))
        Return copy
    End Method
    

    Method copyOfshort:Int[](original:Int[], newLength:Int)
        Local copy:Int[] = New Int[newLength]
        JSystem_S.arraycopy(original, 0, copy, 0, Self.mathUtil_ArrayUtil_t.min(original.Length, newLength))
        Return copy
    End Method
    

    Method copyOfint:Int[](original:Int[], newLength:Int)
        Local copy:Int[] = New Int[newLength]
        JSystem_S.arraycopy(original, 0, copy, 0, Self.mathUtil_ArrayUtil_t.min(original.Length, newLength))
        Return copy
    End Method
    

    Method copyOflong:Long[](original:Long[], newLength:Int)
        Local copy:Long[] = New Long[newLength]
        JSystem_S.arraycopy(original, 0, copy, 0, Self.mathUtil_ArrayUtil_t.min(original.Length, newLength))
        Return copy
    End Method
    

    Method copyOfchar:Int[](original:Int[], newLength:Int)
        Local copy:Int[] = New Int[newLength]
        JSystem_S.arraycopy(original, 0, copy, 0, Self.mathUtil_ArrayUtil_t.min(original.Length, newLength))
        Return copy
    End Method
    

    Method copyOffloat:Float[](original:Float[], newLength:Int)
        Local copy:Float[] = New Float[newLength]
        JSystem_S.arraycopy(original, 0, copy, 0, Self.mathUtil_ArrayUtil_t.min(original.Length, newLength))
        Return copy
    End Method
    

    Method copyOfdouble:Double[](original:Double[], newLength:Int)
        Local copy:Double[] = New Double[newLength]
        JSystem_S.arraycopy(original, 0, copy, 0, Self.mathUtil_ArrayUtil_t.min(original.Length, newLength))
        Return copy
    End Method
    

    Method copyOfboolean:Int[](original:Int[], newLength:Int)
        Local copy:Int[] = New Int[newLength]
        JSystem_S.arraycopy(original, 0, copy, 0, Self.mathUtil_ArrayUtil_t.min(original.Length, newLength))
        Return copy
    End Method
    

    Method reverse(intArray:Int[])
        Local length:Int = intArray.Length - 1
        Local temp:Int = 0
        Local size:Int = length / 2
        If 1 Then
            Local index:Int = 0
            #jl1
            While index <= size
            temp = intArray[index]
            intArray[index] = intArray[length - index]
            intArray[length - index] = temp
                index :+ 1
            Wend
        End If
    End Method
    

    Method flip(intArray:Int[], width:Int, height:Int)
        Local length:Int = height - 1
        Local temp:Int = 0
        Local index:Int = 0
        Local rowIndex:Int = 0
        If 1 Then
            Local y:Int = 0
            #jl2
            While y <= (length / 2)
            If 1 Then
                Local x:Int = 0
                #jl3
                While x < width
                rowIndex = ((length - y) * width)
                index = x + (y * width)
                temp = intArray[index]
                intArray[index] = intArray[rowIndex + x]
                intArray[rowIndex + x] = temp
                    x :+ 1
                Wend
            End If
                y :+ 1
            Wend
        End If
    End Method
    

    Method toStringFromTwoDimensionaArray:String(twoDimensionalIntArray:Int[][])
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        Local commonSeps_l:CommonSeps = CommonSeps_S.getInstance()
        Local endIndex:Int = twoDimensionalIntArray.Length
        Local endIndex2:Int = twoDimensionalIntArray[0].Length
        If 1 Then
            Local index:Int = 0
            #jl4
            While index < endIndex
            stringBuffer.append(commonSeps_l.BRACE_OPEN)
            If 1 Then
                Local index2:Int = 0
                #jl5
                While index2 < endIndex2
                stringBuffer.appendint(Int(twoDimensionalIntArray[index][index2]))
                stringBuffer.append(commonSeps_l.COMMA_SEP)
                    index2 :+ 1
                Wend
            End If
            stringBuffer.append(commonSeps_l.BRACE_CLOSE)
            stringBuffer.append(commonSeps_l.NEW_LINE)
                index :+ 1
            Wend
        End If
        Return stringBuffer.toString()
    End Method
    

    Method toStringFromObjectArray:String(objectArray:Object[])
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        Local commonSeps_l:CommonSeps = CommonSeps_S.getInstance()
        If 1 Then
            Local index:Int = 0
            #jl6
            While index < objectArray.Length
            stringBuffer.append(StringUtil_S.getInstance().toString(objectArray[index]))
            stringBuffer.append(commonSeps_l.COMMA_SEP)
                index :+ 1
            Wend
        End If
        Return stringBuffer.toString()
    End Method
    

    Method toStringFromByteArray:String(byteArray:Int[])
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        Local commonSeps_l:CommonSeps = CommonSeps_S.getInstance()
        If 1 Then
            Local index:Int = 0
            #jl7
            While index < byteArray.Length
            stringBuffer.appendbyte(byteArray[index])
            stringBuffer.append(commonSeps_l.COMMA_SEP)
                index :+ 1
            Wend
        End If
        Return stringBuffer.toString()
    End Method
End Type

Type ArrayUtil_S
    Global jinst:ArrayUtil_S
    Field instance:ArrayUtil

    Function jc:ArrayUtil_S()
        If jinst = Null Then
            jinst = New ArrayUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New ArrayUtil.jinit_ArrayUtil()
    End Method
    

    Function getInstance:ArrayUtil()
        Return ArrayUtil_S.jc().instance
    End Function
End Type

