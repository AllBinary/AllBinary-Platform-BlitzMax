' Generated Code Do Not Modify
' package org.allbinary.logic.math
' juses JLong

Type SmallLongFactory Extends JObject
    Field NEGATIVE_MAX:Int
    Field POSITIVE_MAX:Int
    Field INTEGER_ARRAY_SmallLongFactory:JLong[]
    Field STRING_ARRAY_SmallLongFactory:String[]
    Field MIN:Int
    Field lastMin:Int
    Field lastNegativeMin:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_SmallLongFactory()
        Self.NEGATIVE_MAX = 500
        Self.POSITIVE_MAX = $2D1
        Self.INTEGER_ARRAY_SmallLongFactory = New JLong[Self.NEGATIVE_MAX + Self.POSITIVE_MAX]
        Self.STRING_ARRAY_SmallLongFactory = New String[Self.NEGATIVE_MAX + Self.POSITIVE_MAX]
        Self.MIN = 0
        Self.lastMin = 0
        Self.lastNegativeMin = 0
    End Method
    

    Method initWithRange(value:Int, negativeValue:Int)
        If 1 Then
            Local index:Int = value - 1
            #jl1
            While index >= Self.lastMin
            Self.INTEGER_ARRAY_SmallLongFactory[index + Self.NEGATIVE_MAX] = New JLong.jinit_JLong(index)
                index :- 1
            Wend
        End If
        If 1 Then
            Local index:Int = negativeValue - 1
            #jl2
            While index >= Self.lastNegativeMin
            Self.INTEGER_ARRAY_SmallLongFactory[index] = New JLong.jinit_JLong(-index)
                index :- 1
            Wend
        End If
        If Self.lastMin < value Then
            Self.lastMin = value
            Self.MIN = value
        End If
        If Self.lastNegativeMin < negativeValue Then
            Self.lastNegativeMin = negativeValue
        End If
    End Method
    

    Method init()
        If Self.INTEGER_ARRAY_SmallLongFactory[0] = Null Then
            If (Self.lastMin < Self.POSITIVE_MAX) Or (Self.lastNegativeMin < Self.NEGATIVE_MAX) Then
                If 1 Then
                    Local index:Int = Self.POSITIVE_MAX - 1
                    #jl3
                    While index >= Self.lastMin
                    Self.INTEGER_ARRAY_SmallLongFactory[index + Self.NEGATIVE_MAX] = New JLong.jinit_JLong(index)
                        index :- 1
                    Wend
                End If
                If 1 Then
                    Local index:Int = Self.NEGATIVE_MAX - 1
                    #jl4
                    While index >= Self.lastNegativeMin
                    Self.INTEGER_ARRAY_SmallLongFactory[index] = New JLong.jinit_JLong(-index)
                        index :- 1
                    Wend
                End If
                Self.lastMin = Self.POSITIVE_MAX
                Self.lastNegativeMin = Self.NEGATIVE_MAX
            End If
        End If
    End Method
    

    Method jinit_SmallLongFactory:SmallLongFactory()
        Self.jfields_SmallLongFactory()
        Return Self
    End Method
    

    Method getInstanceNoThrow:JLong(index:Long)
        If (index + Long(Self.NEGATIVE_MAX)) > Long((Self.INTEGER_ARRAY_SmallLongFactory.Length - 1)) Then
            Return Self.INTEGER_ARRAY_SmallLongFactory[-1 + Self.NEGATIVE_MAX]
        End If
        Return Self.INTEGER_ARRAY_SmallLongFactory[(Int(index)) + Self.NEGATIVE_MAX]
    End Method
    

    Method getString:String(index:Int)
        Local i:Int = index + Self.NEGATIVE_MAX
        If Self.STRING_ARRAY_SmallLongFactory[i] = Null Then
            Self.STRING_ARRAY_SmallLongFactory[i] = Self.INTEGER_ARRAY_SmallLongFactory[i].toString()
        End If
        Return Self.STRING_ARRAY_SmallLongFactory[i]
    End Method
End Type

Type SmallLongFactory_S
    Global jinst:SmallLongFactory_S
    Field instance:SmallLongFactory

    Function jc:SmallLongFactory_S()
        If jinst = Null Then
            jinst = New SmallLongFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New SmallLongFactory.jinit_SmallLongFactory()
    End Method
    

    Function getInstance:SmallLongFactory()
        Return SmallLongFactory_S.jc().instance
    End Function
End Type

