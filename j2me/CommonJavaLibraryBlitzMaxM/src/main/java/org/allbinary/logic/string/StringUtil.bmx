' Generated Code Do Not Modify
' package org.allbinary.logic.string
' juses

Type StringUtil Extends JObject
    Field INIT_STRING:String
    Field NULL_STRING:String
    Field EMPTY_STRING:String
    Field ONE_EMPTY_STRING_ARRAY:String[]
    Field ONE_EMPTY_STRING_ARRAY_OF_ARRAYS:String[][]
    Field stringArray_StringUtil:String[]

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_StringUtil()
        Self.INIT_STRING = JR.newString("")
        Self.NULL_STRING = "null"
        Self.EMPTY_STRING = ""
        Self.ONE_EMPTY_STRING_ARRAY = [String(Self.EMPTY_STRING)]
        Self.ONE_EMPTY_STRING_ARRAY_OF_ARRAYS = JR.jnewArray2_String(0, 0)
        Self.stringArray_StringUtil = New String[0]
    End Method
    

    Method jinit_StringUtil:StringUtil()
        Self.jfields_StringUtil()
        Return Self
    End Method
    

    Method getNonNull:String(string__l:String)
        Return string__l
    End Method
    

    Method getArrayInstance:String[]()
        Return Self.stringArray_StringUtil
    End Method
    

    Method count:Int(string__l:String, aChar:Int)
        Local count:Int = 0
        Local size:Int = (string__l).Length
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            If (string__l)[index] = aChar Then
                count :+ 1
            End If
                index :+ 1
            Wend
        End If
        Return count
    End Method
    

    Method toString:String(anyType:Object)
        If anyType <> Null Then
            Return anyType.toString()
        Else
            Return Self.NULL_STRING
        End If
        Return ""
    End Method
End Type

Type StringUtil_S
    Global jinst:StringUtil_S
    Field instance:StringUtil

    Function jc:StringUtil_S()
        If jinst = Null Then
            jinst = New StringUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New StringUtil.jinit_StringUtil()
    End Method

    Function jnewArray2_String:String[][](a:Int, b:Int)
        Local result:String[][] = New String[][a]
        For Local i:Int = 0 Until a
            result[i] = New String[b]
        Next
        Return result
    End Function
    

    Function getInstance:StringUtil()
        Return StringUtil_S.jc().instance
    End Function
End Type

