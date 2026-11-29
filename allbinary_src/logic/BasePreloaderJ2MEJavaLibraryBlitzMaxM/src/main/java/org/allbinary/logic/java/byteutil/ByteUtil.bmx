' Generated Code Do Not Modify
' package org.allbinary.logic.java.byteutil
' juses

Type ByteUtil Extends JObject
    

    Method jinit_ByteUtil:ByteUtil()
        Return Self
    End Method
    

    Method xor:Int[](array:Int[], mask:Int)
        Local bytes:Int[] = New Int[array.Length]
        Local size:Int = array.Length
        Local index:Int = 0
        Local currentByte:Int = 0
        #jl1
        While index < size
            currentByte = array[index]
            bytes[index] = JR.toByte(Int((currentByte ~ mask)))
            index :+ 1
        Wend
        Return bytes
    End Method
    

    Method not_:Int[](array:Int[])
        Local bytes:Int[] = New Int[array.Length]
        Local size:Int = array.Length
        Local index:Int = 0
        #jl2
        While index < size
            bytes[index] = JR.toByte(Int(~array[index]))
            index :+ 1
        Wend
        Return bytes
    End Method
    

    Method xorByte:Int[](array:Int[], index:Int)
        Local mask:Int = 0
        If index = 0 Then
            mask = 1
        End If
        If index = 1 Then
            mask = 2
        End If
        If index = 2 Then
            mask = 4
        End If
        If index = 3 Then
            mask = 8
        End If
        If index = 4 Then
            mask = 16
        End If
        If index = 5 Then
            mask = 32
        End If
        If index = 6 Then
            mask = 64
        End If
        If index = 7 Then
            mask = JR.toByte(Int(-127))
        End If
        Return Self.xor(array, mask)
    End Method
    

    Method compare:Int(newByteArray:Int[], oldByteArray:Int[])
        If newByteArray.Length <> oldByteArray.Length Then
            Return False
        Else
        End If
        Local size:Int = newByteArray.Length
        If 1 Then
            Local index:Int = 0
            #jl3
            While index < size
            If newByteArray[index] <> oldByteArray[index] Then
                Return False
            End If
                index :+ 1
            Wend
        End If
        Return True
    End Method
    

    Method compareWithStats:Int(newByteArray:Int[], newSize:Int, oldByteArray:Int[], stats:Int[])
        If newSize <> oldByteArray.Length Then
            stats[0] = -1
            stats[2] = newSize
            stats[3] = oldByteArray.Length
            Return False
        Else
            stats[0] = newSize
        End If
        stats[1] = 0
        Local size:Int = newSize
        If 1 Then
            Local index:Int = 0
            #jl4
            While index < size
            If newByteArray[index] <> oldByteArray[index] Then
                Return False
            End If
            stats[1] :+ 1
                index :+ 1
            Wend
        End If
        Return True
    End Method
End Type

Type ByteUtil_S
    Global jinst:ByteUtil_S
    Field instance:ByteUtil

    Function jc:ByteUtil_S()
        If jinst = Null Then
            jinst = New ByteUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New ByteUtil.jinit_ByteUtil()
    End Method
    

    Function getInstance:ByteUtil()
        Return ByteUtil_S.jc().instance
    End Function
End Type

