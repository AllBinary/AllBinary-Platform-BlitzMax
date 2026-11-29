' Generated Code Do Not Modify
' package org.allbinary.logic.math.permutations
' juses TsUtil JSystem Visitor ComparableObject Arrays ObjectPermutationVisitor

Type OrderedObjectArrayPermutationUtil Extends JObject
    Field TOTAL_ITERATIONS_TABLE_OrderedObjectArrayPermutationUtil:String
    Field FINISHED_OrderedObjectArrayPermutationUtil:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_OrderedObjectArrayPermutationUtil()
        Self.TOTAL_ITERATIONS_TABLE_OrderedObjectArrayPermutationUtil = "Total Iterations: "
        Self.FINISHED_OrderedObjectArrayPermutationUtil = "~nFINISHED"
    End Method
    

    Method jinit_OrderedObjectArrayPermutationUtil:OrderedObjectArrayPermutationUtil()
        Self.jfields_OrderedObjectArrayPermutationUtil()
        Return Self
    End Method
    

    Method getNext(data:Object[])
        Local length:Int = data.Length
        Local i:Int = length - 1
        Local tsUtil_l:TsUtil = TsUtil_S.getInstance()
        #jl1
        While tsUtil_l.hashCode(data[i - 1]) >= tsUtil_l.hashCode(data[i])
            i = i - 1
        Wend
        Local j:Int = length
        #jl2
        While tsUtil_l.hashCode(data[j - 1]) <= tsUtil_l.hashCode(data[i - 1])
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
    

    Method swap(data:Object[], a:Int, b:Int)
        Local temp:Object = data[a]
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
    

    Method generate(data:Object[], visitor_l:Visitor)
        Local iterations:Long = Self.factorial(data.Length)
        JR.out_print(Self.TOTAL_ITERATIONS_TABLE_OrderedObjectArrayPermutationUtil)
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
        JR.out_println(Self.FINISHED_OrderedObjectArrayPermutationUtil)
    End Method
End Type

Type OrderedObjectArrayPermutationUtil_S
    Global jinst:OrderedObjectArrayPermutationUtil_S
    Field instance:OrderedObjectArrayPermutationUtil

    Function jc:OrderedObjectArrayPermutationUtil_S()
        If jinst = Null Then
            jinst = New OrderedObjectArrayPermutationUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New OrderedObjectArrayPermutationUtil.jinit_OrderedObjectArrayPermutationUtil()
    End Method
    

    Function getInstance:OrderedObjectArrayPermutationUtil()
        Return OrderedObjectArrayPermutationUtil_S.jc().instance
    End Function
    

    Function main(args:String[])
        Local TOTAL:Int = 7
        Local data:Object[] = New Object[TOTAL]
        If 1 Then
            Local i:Int = 0
            #jl6
            While i < TOTAL
            data[i] = New ComparableObject.jinit_ComparableObject()
                i :+ 1
            Wend
        End If
        Arrays_S.sort(data)
        Local permutationVisitor:ObjectPermutationVisitor = New ObjectPermutationVisitor.jinit_ObjectPermutationVisitor(data)
        Local ORIGINAL_DATA_LABEL:String = "Original Data: "
        JR.out_print(ORIGINAL_DATA_LABEL)
        permutationVisitor.visit(data)
        OrderedObjectArrayPermutationUtil_S.getInstance().generate(data, permutationVisitor)
    End Function
End Type

