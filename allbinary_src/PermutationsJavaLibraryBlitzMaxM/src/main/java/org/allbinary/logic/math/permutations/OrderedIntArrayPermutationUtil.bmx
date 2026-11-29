' Generated Code Do Not Modify
' package org.allbinary.logic.math.permutations
' juses JSystem Visitor IntPermutationVisitor StringMaker

Type OrderedIntArrayPermutationUtil Extends JObject
    Field TOTAL_ITERATIONS_TABLE_OrderedIntArrayPermutationUtil:String
    Field FINISHED_OrderedIntArrayPermutationUtil:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_OrderedIntArrayPermutationUtil()
        Self.TOTAL_ITERATIONS_TABLE_OrderedIntArrayPermutationUtil = "Total Iterations: "
        Self.FINISHED_OrderedIntArrayPermutationUtil = "~nFINISHED"
    End Method
    

    Method jinit_OrderedIntArrayPermutationUtil:OrderedIntArrayPermutationUtil()
        Self.jfields_OrderedIntArrayPermutationUtil()
        Return Self
    End Method
    

    Method getNext(data:Int[])
        Local length:Int = data.Length
        Local i:Int = length - 1
        #jl1
        While data[i - 1] >= data[i]
            i = i - 1
        Wend
        Local j:Int = length
        #jl2
        While data[j - 1] <= data[i - 1]
            j = j - 1
        Wend
        Self.swap(data, i - 1, j - 1)
        i :+ 1
        j = length
        #jl3
        While i < j
            Self.swap(data, i - 1, j - 1)
            i :+ 1
            j :- 1
        Wend
    End Method
    

    Method swap(data:Int[], a:Int, b:Int)
        Local temp:Int = data[a]
        data[a] = data[b]
        data[b] = temp
    End Method
    

    Method factorial:Long(dataLength:Int)
        Local temp:Long = 1:Long
        If dataLength > 1 Then
            If 1 Then
                Local i:Int = 1
                #jl4
                While i <= dataLength
                temp :* Long(i)
                    i :+ 1
                Wend
            End If
        End If
        Return temp
    End Method
    

    Method generate(data:Int[], visitor_l:Visitor)
        Local iterations:Long = Self.factorial(data.Length)
        JR.out_print(Self.TOTAL_ITERATIONS_TABLE_OrderedIntArrayPermutationUtil)
        JR.out_println(String(iterations))
        If 1 Then
            Local count:Long = 0:Long
            #jl5
            While count < (iterations - 1:Long)
            Self.getNext(data)
            visitor_l.visit(Self)
                count :+ 1
            Wend
        End If
        JR.out_println(Self.FINISHED_OrderedIntArrayPermutationUtil)
    End Method
End Type

Type OrderedIntArrayPermutationUtil_S
    Global jinst:OrderedIntArrayPermutationUtil_S
    Field instance:OrderedIntArrayPermutationUtil

    Function jc:OrderedIntArrayPermutationUtil_S()
        If jinst = Null Then
            jinst = New OrderedIntArrayPermutationUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New OrderedIntArrayPermutationUtil.jinit_OrderedIntArrayPermutationUtil()
    End Method
    

    Function getInstance:OrderedIntArrayPermutationUtil()
        Return OrderedIntArrayPermutationUtil_S.jc().instance
    End Function
    

    Function main(args:String[])
        Local TOTAL:Int = 3
        Local data:Int[] = New Int[TOTAL]
        If 1 Then
            Local i:Int = 0
            #jl6
            While i < TOTAL
            data[i] = i
                i :+ 1
            Wend
        End If
        Local permutationVisitor:IntPermutationVisitor = New IntPermutationVisitor.jinit_IntPermutationVisitor(data)
        Local ORIGINAL_DATA_LABEL:String = "Original Data: "
        JR.out_print(ORIGINAL_DATA_LABEL)
        permutationVisitor.print(data, New StringMaker.jinit_StringMaker())
        OrderedIntArrayPermutationUtil_S.getInstance().generate(data, permutationVisitor)
    End Function
End Type

