' Generated Code Do Not Modify
' package org.allbinary.logic.math
' juses Exception StringMaker

Type PrimitiveLongSingleton Extends JObject
    Field UNK:Int[]
    Field NUMBER_ARRAY:Int[]
    Field NUMBER_CHAR_ARRAY:Int[]
    Field NUMBER_CHAR_ARRAYS:Int[][]
    Field ZERO:Int[]

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_PrimitiveLongSingleton()
        Self.UNK = [Int(Asc("U")), Int(Asc("n")), Int(Asc("k"))]
        Self.NUMBER_ARRAY = [Int(0), Int(1), Int(2), Int(3), Int(4), Int(5), Int(6), Int(7), Int(8), Int(9)]
        Self.NUMBER_CHAR_ARRAY = [Int(Asc("0")), Int(Asc("1")), Int(Asc("2")), Int(Asc("3")), Int(Asc("4")), Int(Asc("5")), Int(Asc("6")), Int(Asc("7")), Int(Asc("8")), Int(Asc("9"))]
        Self.NUMBER_CHAR_ARRAYS = [[Int(Asc("0"))], [Int(Asc("1"))], [Int(Asc("2"))], [Int(Asc("3"))], [Int(Asc("4"))], [Int(Asc("5"))], [Int(Asc("6"))], [Int(Asc("7"))], [Int(Asc("8"))], [Int(Asc("9"))]]
        Self.ZERO = [Int(Self.NUMBER_CHAR_ARRAY[0])]
    End Method

    Method jinit_PrimitiveLongSingleton:PrimitiveLongSingleton()
        Self.jfields_PrimitiveLongSingleton()
        Return Self
    End Method
    

    Method getNumberFromChar:Int(numberAsChar:Int)
        Local size:Int = Self.NUMBER_CHAR_ARRAY.Length
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            If Self.NUMBER_CHAR_ARRAY[index] = numberAsChar Then
                Return Self.NUMBER_ARRAY[index]
            End If
                index :+ 1
            Wend
        End If
        Throw New Exception.jinit_Exception(New StringMaker.jinit_StringMaker().append("numberAsChar was not in array: ").appendchar(numberAsChar).toString())
    End Method
End Type

Type PrimitiveLongSingleton_S
    Global jinst:PrimitiveLongSingleton_S
    Field instance:PrimitiveLongSingleton

    Function jc:PrimitiveLongSingleton_S()
        If jinst = Null Then
            jinst = New PrimitiveLongSingleton_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New PrimitiveLongSingleton.jinit_PrimitiveLongSingleton()
    End Method
    

    Function getInstance:PrimitiveLongSingleton()
        Return PrimitiveLongSingleton_S.jc().instance
    End Function
End Type

