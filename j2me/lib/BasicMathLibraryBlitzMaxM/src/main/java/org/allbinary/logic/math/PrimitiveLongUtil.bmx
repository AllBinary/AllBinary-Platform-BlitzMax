' Generated Code Do Not Modify
' package org.allbinary.logic.math
' juses NullUtil LogUtil CommonStrings Exception PrimitiveLongSingleton MathUtil

Type PrimitiveLongUtil Extends JObject
    Field logUtil_t:LogUtil
    Field powerOfTen_PrimitiveLongUtil:Int
    Field maxValue_PrimitiveLongUtil:Int
    Field maxDigits_PrimitiveLongUtil:Int
    Field charArray_PrimitiveLongUtil:Int[]
    Field currentTotalDigits_PrimitiveLongUtil:Int
    Field primitiveLongSingleton_PrimitiveLongUtil_t:PrimitiveLongSingleton

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_PrimitiveLongUtil()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.primitiveLongSingleton_PrimitiveLongUtil_t = PrimitiveLongSingleton_S.getInstance()
    End Method
    

    Method jinit_PrimitiveLongUtil:PrimitiveLongUtil(powerOfTen:Int, unused:Object)
        Self.jfields_PrimitiveLongUtil()
        Self.maxDigits_PrimitiveLongUtil = MathUtil_S.getInstance().getTotalDigits(powerOfTen)
        Self.powerOfTen_PrimitiveLongUtil = powerOfTen
        Self.maxValue_PrimitiveLongUtil = (powerOfTen * 10) - 1
        Self.charArray_PrimitiveLongUtil = New Int[Self.maxDigits_PrimitiveLongUtil]
        Return Self
    End Method
    

    Method getCharArray:Int[](value:Int)
        If value < 10 Then
            Self.setCurrentTotalDigits(1)
            Return Self.primitiveLongSingleton_PrimitiveLongUtil_t.NUMBER_CHAR_ARRAYS[value]
        End If
        If value > Self.maxValue_PrimitiveLongUtil Then
            Self.setCurrentTotalDigits(3)
            Return Self.primitiveLongSingleton_PrimitiveLongUtil_t.UNK
        End If
        Local index:Int = 0
        Local div:Int = Self.powerOfTen_PrimitiveLongUtil
        Local lastValue:Int = 0
        #jl1
        While div >= 1
            Local digit:Int = (value - lastValue) / JR.nzI(div)
            If (digit >= 0) And (digit < 10) Then
                If (digit = 0) And (index = 0) Then
                Else
                    JR.ptrI(Self.charArray_PrimitiveLongUtil, JR.postAddI(index, 1))[0] = Self.primitiveLongSingleton_PrimitiveLongUtil_t.NUMBER_CHAR_ARRAY[digit]
                End If
                lastValue :+ digit * div
            End If
            div = div / 10
        Wend
        Self.setCurrentTotalDigits(index)
        Return Self.charArray_PrimitiveLongUtil
    End Method
    

    Method setCurrentTotalDigits(currentTotalDigits:Int)
        Self.currentTotalDigits_PrimitiveLongUtil = currentTotalDigits
    End Method
    

    Method getCurrentTotalDigits:Int()
        Return Self.currentTotalDigits_PrimitiveLongUtil
    End Method
    

    Method getMaxDigits:Int()
        Return Self.maxDigits_PrimitiveLongUtil
    End Method
End Type

Type PrimitiveLongUtil_S
    Global jinst:PrimitiveLongUtil_S

    Function jc:PrimitiveLongUtil_S()
        If jinst = Null Then
            jinst = New PrimitiveLongUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function createPowerOfTen:PrimitiveLongUtil(powerOfTen:Int)
        Local primitiveLongUtil_l:PrimitiveLongUtil = New PrimitiveLongUtil.jinit_PrimitiveLongUtil(powerOfTen, NullUtil_S.getInstance().NULL_OBJECT)
        If (powerOfTen Mod 10) <> 0 Then
            Local logUtil_l:LogUtil = LogUtil_S.getInstance()
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            logUtil_l.put(commonStrings_l.EXCEPTION_t, primitiveLongUtil_l, commonStrings_l.CONSTRUCTOR_t, New Exception.jinit_Exception("Max must be power of 10"))
        End If
        Return primitiveLongUtil_l
    End Function
End Type

