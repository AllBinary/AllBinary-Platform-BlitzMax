' Generated Code Do Not Modify
' package org.allbinary.logic.string
' juses JInteger JLong JFloat JSystem

Type StringMaker Extends JObject
    Field charArray_StringMaker:Int[]
    Field currentLength_StringMaker:Int
    

    Method jinit_StringMaker:StringMaker()
        Self.charArray_StringMaker = New Int[20]
        Return Self
    End Method
    

    Method append:StringMaker(string__l:String)
        Local stringLength:Int = (string__l).Length
        Self.ensureCapacity(Self.currentLength_StringMaker + stringLength)
        JR.string_getChars(string__l, 0, stringLength, Self.charArray_StringMaker, Self.currentLength_StringMaker)
        Self.currentLength_StringMaker :+ stringLength
        Return Self
    End Method
    

    Method appendchar:StringMaker(c:Int)
        Self.ensureCapacity(Self.currentLength_StringMaker + 1)
        JR.ptrI(Self.charArray_StringMaker, JR.postAddI(Self.currentLength_StringMaker, 1))[0] = c
        Return Self
    End Method
    

    Method appendCharArray:StringMaker(charArray:Int[], start:Int, end_:Int)
        Self.ensureCapacity(Self.currentLength_StringMaker + (end_ - start))
        If 1 Then
            Local index:Int = start
            #jl1
            While index < end_
            JR.ptrI(Self.charArray_StringMaker, JR.postAddI(Self.currentLength_StringMaker, 1))[0] = charArray[index]
                index :+ 1
            Wend
        End If
        Return Self
    End Method
    

    Method appendbyte:StringMaker(b:Int)
        Self.append(JInteger_S.toString(b))
        Return Self
    End Method
    

    Method appendshort:StringMaker(b:Int)
        Self.append(JInteger_S.toString(b))
        Return Self
    End Method
    

    Method appendint:StringMaker(i:Int)
        Self.append(JInteger_S.toString(i))
        Return Self
    End Method
    

    Method appendlong:StringMaker(l:Long)
        Self.append(JLong_S.toString(l))
        Return Self
    End Method
    

    Method appendfloat:StringMaker(f:Float)
        Self.append(JFloat_S.toString(f))
        Return Self
    End Method
    

    Method appendboolean:StringMaker(bool:Int)
        If bool Then
            Self.ensureCapacity(Self.currentLength_StringMaker + 4)
            JR.ptrI(Self.charArray_StringMaker, JR.postAddI(Self.currentLength_StringMaker, 1))[0] = Asc("t")
            JR.ptrI(Self.charArray_StringMaker, JR.postAddI(Self.currentLength_StringMaker, 1))[0] = Asc("r")
            JR.ptrI(Self.charArray_StringMaker, JR.postAddI(Self.currentLength_StringMaker, 1))[0] = Asc("u")
            JR.ptrI(Self.charArray_StringMaker, JR.postAddI(Self.currentLength_StringMaker, 1))[0] = Asc("e")
        Else
            Self.ensureCapacity(Self.currentLength_StringMaker + 5)
            JR.ptrI(Self.charArray_StringMaker, JR.postAddI(Self.currentLength_StringMaker, 1))[0] = Asc("f")
            JR.ptrI(Self.charArray_StringMaker, JR.postAddI(Self.currentLength_StringMaker, 1))[0] = Asc("a")
            JR.ptrI(Self.charArray_StringMaker, JR.postAddI(Self.currentLength_StringMaker, 1))[0] = Asc("l")
            JR.ptrI(Self.charArray_StringMaker, JR.postAddI(Self.currentLength_StringMaker, 1))[0] = Asc("s")
            JR.ptrI(Self.charArray_StringMaker, JR.postAddI(Self.currentLength_StringMaker, 1))[0] = Asc("e")
        End If
        Return Self
    End Method
    

    Method ensureCapacity(minSize:Int)
        Local oldCapacity:Int = Self.charArray_StringMaker.Length
        If minSize > oldCapacity Then
            Local newCapacity:Int = oldCapacity * 3
            If newCapacity < minSize Then
                newCapacity = minSize
            End If
            Local copy:Int[] = New Int[newCapacity]
            Local min:Int = Self.min(Self.charArray_StringMaker.Length, newCapacity)
            JSystem_S.arraycopy(Self.charArray_StringMaker, 0, copy, 0, min)
            Self.charArray_StringMaker = copy
        End If
    End Method
    

    Method min:Int(value:Int, value2:Int)
        Return JR.iifI((value <= value2), value, value2)
    End Method
    

    Method delete_:StringMaker(start:Int, end_:Int)
        Self.currentLength_StringMaker :- (end_ - start)
        Return Self
    End Method
    

    Method length:Int()
        Return Self.currentLength_StringMaker
    End Method
    

    Method toString:String()
        Return JR.newString(Self.charArray_StringMaker, 0, Self.currentLength_StringMaker)
    End Method
End Type

Type StringMaker_S
    Global jinst:StringMaker_S

    Function jc:StringMaker_S()
        If jinst = Null Then
            jinst = New StringMaker_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

