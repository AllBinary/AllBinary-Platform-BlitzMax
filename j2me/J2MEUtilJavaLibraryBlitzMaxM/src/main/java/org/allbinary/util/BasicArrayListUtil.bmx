' Generated Code Do Not Modify
' package org.allbinary.util
' juses BasicArrayList MyRandomFactory ImmutableBasicArrayList StringMaker CommonLabels CommonPhoneStrings BasicArrayListD JSystem

Type BasicArrayListUtil Extends JObject
    Field NULL_ARRAY_OF_ARRAY:BasicArrayList[][]
    Field myRandomFactory_BasicArrayListUtil_t:MyRandomFactory
    Field immutableInstance_BasicArrayListUtil:BasicArrayList

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BasicArrayListUtil()
        Self.NULL_ARRAY_OF_ARRAY = BasicArrayListUtil_S.jnewArray2_BasicArrayList(0, 0)
        Self.myRandomFactory_BasicArrayListUtil_t = MyRandomFactory_S.getInstance()
        Self.immutableInstance_BasicArrayListUtil = New ImmutableBasicArrayList.jinit_ImmutableBasicArrayList("Immutable", 0)
    End Method

    Method jinit_BasicArrayListUtil:BasicArrayListUtil()
        Self.jfields_BasicArrayListUtil()
        Return Self
    End Method
    

    Method getRandom:Object(list:BasicArrayList)
        Local i_random:Int = Self.getRandomIndex(list)
        Return list.objectArray[i_random]
    End Method
    

    Method getRandomIndex:Int(list:BasicArrayList)
        Return Self.myRandomFactory_BasicArrayListUtil_t.getAbsoluteNextInt(list.size())
    End Method
    

    Method reverse(list:BasicArrayList)
        Local lastMinusOneIndex:Int = list.size() - 2
        Local temp:Object
        Local size:Int = lastMinusOneIndex / 2
        Local secondSwapIndex:Int = 0
        If 1 Then
            Local index:Int = 0
            #jl1
            While index <= size
            secondSwapIndex = lastMinusOneIndex - index
            temp = list.removeAt(index)
            list.addAt(index, list.removeAt(secondSwapIndex))
            list.addAt(secondSwapIndex + 1, temp)
                index :+ 1
            Wend
        End If
    End Method
    

    Method log:String(list:BasicArrayList)
        Local S_LABEL:String = " s: "
        Local size:Int = list.size()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(CommonLabels_S.getInstance().TOTAL_LABEL)
        stringBuffer.appendint(size)
        If 1 Then
            Local index:Int = size - 1
            #jl2
            While index >= 0
            Local usedList:BasicArrayList = BasicArrayList(list.objectArray[index])
            stringBuffer.append(S_LABEL)
            stringBuffer.appendint(usedList.size())
                index :- 1
            Wend
        End If
        Return stringBuffer.toString()
    End Method
    

    Method getImmutableInstance:BasicArrayList()
        Return Self.immutableInstance_BasicArrayListUtil
    End Method
End Type

Type BasicArrayListUtil_S
    Global jinst:BasicArrayListUtil_S
    Field instance:BasicArrayListUtil

    Function jc:BasicArrayListUtil_S()
        If jinst = Null Then
            jinst = New BasicArrayListUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New BasicArrayListUtil.jinit_BasicArrayListUtil()
    End Method

    Function jnewArray2_BasicArrayList:BasicArrayList[][](a:Int, b:Int)
        Local result:BasicArrayList[][] = New BasicArrayList[][a]
        For Local i:Int = 0 Until a
            result[i] = New BasicArrayList[b]
        Next
        Return result
    End Function
    

    Function getInstance:BasicArrayListUtil()
        Return BasicArrayListUtil_S.jc().instance
    End Function
    

    Function main(args:String[])
        Local commonPhoneStrings_l:CommonPhoneStrings = CommonPhoneStrings_S.getInstance()
        Local list:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
        list.add(commonPhoneStrings_l.ONE)
        list.add(commonPhoneStrings_l.TWO)
        list.add(commonPhoneStrings_l.THREE)
        list.add(commonPhoneStrings_l.FOUR)
        list.add(commonPhoneStrings_l.FIVE)
        list.add(commonPhoneStrings_l.SIX)
        list.add(commonPhoneStrings_l.SEVEN)
        list.add(commonPhoneStrings_l.EIGHT)
        list.add(commonPhoneStrings_l.NINE)
        BasicArrayListUtil_S.getInstance().reverse(list)
        JR.out_println(list.toString())
    End Function
End Type

