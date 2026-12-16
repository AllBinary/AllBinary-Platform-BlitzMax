' Generated Code Do Not Modify
' package org.allbinary.game.rand
' juses MathUtil JRandom JSystem JInteger StringMaker CommonSeps RuntimeException

Type MyRandomFactory Extends JObject
    Field mathUtil_MyRandomFactory_t:MathUtil
    Field rand_MyRandomFactory:JRandom

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_MyRandomFactory()
        Self.mathUtil_MyRandomFactory_t = MathUtil_S.getInstance()
    End Method
    

    Method jinit_MyRandomFactory:MyRandomFactory()
        Self.jfields_MyRandomFactory()
        Self.rand_MyRandomFactory = New JRandom.jinit_JRandom(JSystem_S.currentTimeMillis())
        Return Self
    End Method
    

    Method setSeed(seed:Long)
        Self.rand_MyRandomFactory = New JRandom.jinit_JRandom(seed)
    End Method
    

    Method getNextInt:Int(range:Int)
        Local div:Int = (JInteger_S.jc().MAX_VALUE / JR.nzI(range)) + 1
        Return (Self.rand_MyRandomFactory.nextInt() / JR.nzI(div))
    End Method
    

    Method getAbsoluteNextInt:Int(range:Int)
        Return Self.mathUtil_MyRandomFactory_t.abs(Self.getNextInt(range))
    End Method
    

    Method getAbsoluteNextIntAllowZero:Int(range:Int)
        If range = 0 Then
            Return 0
        Else
            Return Self.mathUtil_MyRandomFactory_t.abs(Self.getNextInt(range))
        End If
        Return 0
    End Method
    

    Method shuffle(intArray:Int[])
        Self.shuffleTotal(intArray, intArray.Length * 7)
    End Method
    

    Method shuffleTotal(intArray:Int[], shuffleTotal:Int)
        Local size:Int = intArray.Length
        Local randomIndex:Int = 0
        Local randomIndex2:Int = 0
        Local value:Int = 0
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < shuffleTotal
            randomIndex = Self.getAbsoluteNextIntAllowZero(size)
            randomIndex2 = Self.getAbsoluteNextIntAllowZero(size)
            value = intArray[randomIndex]
            intArray[randomIndex] = intArray[randomIndex2]
            intArray[randomIndex2] = value
                index :+ 1
            Wend
        End If
    End Method
    

    Method shuffle2(intArray:Int[], intArray2:Int[])
        Self.shuffle2Total(intArray, intArray2, intArray.Length * 7)
    End Method
    

    Method shuffle2Total(intArray:Int[], intArray2:Int[], shuffleTotal:Int)
        Local size:Int = intArray.Length
        Local randomIndex:Int = 0
        Local randomIndex2:Int = 0
        Local value:Int = 0
        Local value2:Int = 0
        If 1 Then
            Local index:Int = 0
            #jl2
            While index < shuffleTotal
            randomIndex = Self.getAbsoluteNextIntAllowZero(size)
            randomIndex2 = Self.getAbsoluteNextIntAllowZero(size)
            value = intArray[randomIndex]
            value2 = intArray2[randomIndex]
            intArray[randomIndex] = intArray[randomIndex2]
            intArray[randomIndex2] = value
            intArray2[randomIndex] = intArray2[randomIndex2]
            intArray2[randomIndex2] = value2
                index :+ 1
            Wend
        End If
    End Method
End Type

Type MyRandomFactory_S
    Global jinst:MyRandomFactory_S
    Field instance:MyRandomFactory

    Function jc:MyRandomFactory_S()
        If jinst = Null Then
            jinst = New MyRandomFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New MyRandomFactory.jinit_MyRandomFactory()
    End Method
    

    Function getInstance:MyRandomFactory()
        Return MyRandomFactory_S.jc().instance
    End Function
    

    Function main(args:String[])
        Local randomFactory:MyRandomFactory = MyRandomFactory_S.getInstance()
        Local stringBuilder:StringMaker = New StringMaker.jinit_StringMaker()
        Local commonSeps_l:CommonSeps = CommonSeps_S.getInstance()
        Local size2:Int = 100
        If 1 Then
            Local index:Int = 0
            #jl3
            While index < size2
            stringBuilder.appendint(randomFactory.getAbsoluteNextInt(3)).append(commonSeps_l.COMMA)
                index :+ 1
            Wend
        End If
        JR.out_println(stringBuilder.toString())
        stringBuilder.delete_(0, stringBuilder.length())
        Local intArray:Int[] = New Int[52]
        Local intArray2:Int[] = New Int[52]
        Local size:Int = intArray.Length
        If 1 Then
            Local index:Int = 0
            #jl4
            While index < size
            intArray[index] = index
            intArray2[index] = index
                index :+ 1
            Wend
        End If
        randomFactory.shuffle2(intArray, intArray2)
        If 1 Then
            Local index:Int = 0
            #jl5
            While index < size
            stringBuilder.appendint(intArray[index]).append(commonSeps_l.COMMA)
                index :+ 1
            Wend
        End If
        JR.out_println(stringBuilder.toString())
        stringBuilder.delete_(0, stringBuilder.length())
        If 1 Then
            Local index:Int = 0
            #jl6
            While index < size
            stringBuilder.appendint(intArray2[index]).append(commonSeps_l.COMMA)
                index :+ 1
            Wend
        End If
        JR.out_println(stringBuilder.toString())
        Local found:Int = False
        If 1 Then
            Local index:Int = 0
            #jl7
            While index < size
            found = False
            If 1 Then
                Local index2:Int = 0
                #jl8
                While index2 < size
                If intArray[index2] = index Then
                    found = True
                End If
                    index2 :+ 1
                Wend
            End If
            If (Not found) Then
                Throw New RuntimeException.jinit_RuntimeException()
            End If
                index :+ 1
            Wend
        End If
    End Function
End Type

