' Generated Code Do Not Modify
' package org.allbinary.logic
' juses

Type NullUtil Extends JObject
    Field NULL_OBJECT:Object
    Field NULL_CLASS:String
    Field NULL_OBJECT_ARRAY:Object[]
    Field NULL_CHAR_ARRAY:Int[]
    Field NULL_BYTE_ARRAY:Int[]
    Field NULL_SHORT_ARRAY_ARRAY:Int[][]
    Field NULL_INT_ARRAY:Int[]
    Field NULL_INT_ARRAY_ARRAY:Int[][]
    Field NULL_INT_ARRAY_ARRAY_ARRAY:Int[][][]
    Field NULL_FLOAT_ARRAY:Float[]

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_NullUtil()
        Self.NULL_OBJECT = New JObject
        Self.NULL_CLASS = JR.className(Self.NULL_OBJECT)
        Self.NULL_OBJECT_ARRAY = New Object[0]
        Self.NULL_CHAR_ARRAY = New Int[0]
        Self.NULL_BYTE_ARRAY = New Int[0]
        Self.NULL_SHORT_ARRAY_ARRAY = JR.jnewArray2_Int(0, 0)
        Self.NULL_INT_ARRAY = New Int[0]
        Self.NULL_INT_ARRAY_ARRAY = JR.jnewArray2_Int(0, 0)
        Self.NULL_INT_ARRAY_ARRAY_ARRAY = JR.jnewArray3_Int(0, 0, 0)
        Self.NULL_FLOAT_ARRAY = New Float[0]
    End Method

    Method jinit_NullUtil:NullUtil()
        Self.jfields_NullUtil()
        Return Self
    End Method
End Type

Type NullUtil_S
    Global jinst:NullUtil_S
    Field instance:NullUtil

    Function jc:NullUtil_S()
        If jinst = Null Then
            jinst = New NullUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New NullUtil.jinit_NullUtil()
    End Method
    

    Function getInstance:NullUtil()
        Return NullUtil_S.jc().instance
    End Function
End Type

