' Generated Code Do Not Modify
' package org.allbinary.logic.math
' juses JInteger J2MEUtil AndroidUtil LogUtil StringMaker Exception

Type SmallIntegerSingletonFactory Extends JObject
    Field NEGATIVE_MAX:Int
    Field POSITIVE_MAX:Int
    Field INTEGER_ARRAY_SmallIntegerSingletonFactory:JInteger[]
    Field STRING_ARRAY_SmallIntegerSingletonFactory:String[]
    Field MIN_SmallIntegerSingletonFactory:Int
    Field lastMin_SmallIntegerSingletonFactory:Int
    Field lastNegativeMin_SmallIntegerSingletonFactory:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_SmallIntegerSingletonFactory()
        Self.NEGATIVE_MAX = 500
        Self.POSITIVE_MAX = $2D1
        Self.INTEGER_ARRAY_SmallIntegerSingletonFactory = New JInteger[Self.NEGATIVE_MAX + Self.POSITIVE_MAX]
        Self.STRING_ARRAY_SmallIntegerSingletonFactory = New String[Self.NEGATIVE_MAX + Self.POSITIVE_MAX]
        Self.MIN_SmallIntegerSingletonFactory = 0
        Self.lastMin_SmallIntegerSingletonFactory = 0
        Self.lastNegativeMin_SmallIntegerSingletonFactory = 0
    End Method
    

    Method getMin:Int()
        Local minAllowed:Int = Self.getMinAllowed()
        If Self.MIN_SmallIntegerSingletonFactory <= minAllowed Then
            If J2MEUtil_S.isJ2ME() Then
            ElseIf AndroidUtil_S.isAndroid() Then
                Local logUtil_l:LogUtil = LogUtil_S.getInstance()
                logUtil_l.putF(New StringMaker.jinit_StringMaker().append("Android InputFactory was initialized before GameMidlet: ").appendint(Self.MIN_SmallIntegerSingletonFactory).toString(), Self, "getMin")
                Self.initWithRange($291, 6)
            Else
                Local logUtil_l:LogUtil = LogUtil_S.getInstance()
                logUtil_l.putF(New StringMaker.jinit_StringMaker().append("InputFactory was initialized before GameMidlet or KeyFactoryInitializer - Currently this is occurs on JS build by TouchMotionGestureFactory constructor: ").appendint(Self.MIN_SmallIntegerSingletonFactory).toString(), Self, "getMin")
                Self.initWithRange($2D0, 6)
            End If
        End If
        If Self.MIN_SmallIntegerSingletonFactory <= minAllowed Then
            Local logUtil_l:LogUtil = LogUtil_S.getInstance()
            logUtil_l.put("This means you loaded the InputFactory before determining the platform input size requirements.", Self, "getMin", New Exception.jinit_Exception())
        End If
        Return Self.MIN_SmallIntegerSingletonFactory
    End Method
    

    Method getMinAllowed:Int()
        If J2MEUtil_S.isJ2ME() Then
            Return 0
        Else
            If AndroidUtil_S.isAndroid() Then
                Return $101
            Else
                Return 23
            End If
        End If
        Return 0
    End Method
    

    Method initWithRange(value:Int, negativeValue:Int)
        If 1 Then
            Local index:Int = value - 1
            #jl1
            While index >= Self.lastMin_SmallIntegerSingletonFactory
            Self.INTEGER_ARRAY_SmallIntegerSingletonFactory[index + Self.NEGATIVE_MAX] = New JInteger.jinit_JInteger(index)
                index :- 1
            Wend
        End If
        If 1 Then
            Local index:Int = negativeValue - 1
            #jl2
            While index >= Self.lastNegativeMin_SmallIntegerSingletonFactory
            Self.INTEGER_ARRAY_SmallIntegerSingletonFactory[index] = New JInteger.jinit_JInteger(-index)
                index :- 1
            Wend
        End If
        If Self.lastMin_SmallIntegerSingletonFactory < value Then
            Self.lastMin_SmallIntegerSingletonFactory = value
            Self.MIN_SmallIntegerSingletonFactory = value
        End If
        If Self.lastNegativeMin_SmallIntegerSingletonFactory < negativeValue Then
            Self.lastNegativeMin_SmallIntegerSingletonFactory = negativeValue
        End If
    End Method
    

    Method init()
        If (Self.lastMin_SmallIntegerSingletonFactory < Self.POSITIVE_MAX) Or (Self.lastNegativeMin_SmallIntegerSingletonFactory < Self.NEGATIVE_MAX) Then
            If 1 Then
                Local index:Int = Self.POSITIVE_MAX - 1
                #jl3
                While index >= Self.lastMin_SmallIntegerSingletonFactory
                Self.INTEGER_ARRAY_SmallIntegerSingletonFactory[index + Self.NEGATIVE_MAX] = New JInteger.jinit_JInteger(index)
                    index :- 1
                Wend
            End If
            If 1 Then
                Local index:Int = Self.NEGATIVE_MAX - 1
                #jl4
                While index >= Self.lastNegativeMin_SmallIntegerSingletonFactory
                Self.INTEGER_ARRAY_SmallIntegerSingletonFactory[index] = New JInteger.jinit_JInteger(-index)
                    index :- 1
                Wend
            End If
            Self.lastMin_SmallIntegerSingletonFactory = Self.POSITIVE_MAX
            Self.MIN_SmallIntegerSingletonFactory = Self.lastMin_SmallIntegerSingletonFactory
            Self.lastNegativeMin_SmallIntegerSingletonFactory = Self.NEGATIVE_MAX
        End If
    End Method
    

    Method jinit_SmallIntegerSingletonFactory:SmallIntegerSingletonFactory()
        Self.jfields_SmallIntegerSingletonFactory()
        Self.initWithRange(23, 0)
        Return Self
    End Method
    

    Method getAt:JInteger(index:Int)
        Return Self.INTEGER_ARRAY_SmallIntegerSingletonFactory[index + Self.NEGATIVE_MAX]
    End Method
    

    Method getAtNoThrow:JInteger(index:Int)
        If (index + Self.NEGATIVE_MAX) > (Self.INTEGER_ARRAY_SmallIntegerSingletonFactory.Length - 1) Then
            Return Self.INTEGER_ARRAY_SmallIntegerSingletonFactory[-1 + Self.NEGATIVE_MAX]
        End If
        Return Self.INTEGER_ARRAY_SmallIntegerSingletonFactory[index + Self.NEGATIVE_MAX]
    End Method
    

    Method createInstance:JInteger(index:Int)
        Local integer_l:JInteger = JR.boxInteger(Self.getAt(index))
        If integer_l = Null Then
            integer_l = New JInteger.jinit_JInteger(index)
        End If
        Return integer_l
    End Method
    

    Method getString:String(index:Int)
        Local i:Int = index + Self.NEGATIVE_MAX
        If Self.STRING_ARRAY_SmallIntegerSingletonFactory[i] = Null Then
            Self.STRING_ARRAY_SmallIntegerSingletonFactory[i] = Self.INTEGER_ARRAY_SmallIntegerSingletonFactory[i].toString()
        End If
        Return Self.STRING_ARRAY_SmallIntegerSingletonFactory[i]
    End Method
End Type

Type SmallIntegerSingletonFactory_S
    Global jinst:SmallIntegerSingletonFactory_S
    Field instance:SmallIntegerSingletonFactory

    Function jc:SmallIntegerSingletonFactory_S()
        If jinst = Null Then
            jinst = New SmallIntegerSingletonFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New SmallIntegerSingletonFactory.jinit_SmallIntegerSingletonFactory()
    End Method
    

    Function getInstance:SmallIntegerSingletonFactory()
        Return SmallIntegerSingletonFactory_S.jc().instance
    End Function
End Type

