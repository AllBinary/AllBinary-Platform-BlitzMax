' Generated Code Do Not Modify
' package org.allbinary.logic.system.security.crypt
' juses StringMaker JByte CommonSeps CommonStrings PreLogUtil StringUtil Exception Tokenizer BasicArrayListD BasicArrayList NullUtil

Type DatabaseEncoder Extends JObject
    

    Method jinit_DatabaseEncoder:DatabaseEncoder()
        Return Self
    End Method
End Type

Type DatabaseEncoder_S
    Global jinst:DatabaseEncoder_S

    Function jc:DatabaseEncoder_S()
        If jinst = Null Then
            jinst = New DatabaseEncoder_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function encode:String(value:Int[])
        Try
            Local array:Int[] = value
            Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
            If 1 Then
                Local index:Int = 0
                #jl1
                While index < array.Length
                stringBuffer.append(New JByte.jinit_JByte(array[index]).toString())
                If index < (array.Length - 1) Then
                    stringBuffer.append(CommonSeps_S.getInstance().SPACE)
                End If
                    index :+ 1
                Wend
            End If
            Return stringBuffer.toString()
        Catch e:Exception
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            PreLogUtil_S.putOE(commonStrings_l.EXCEPTION_t, "DatabaseEncoder", "decode", e)
            Return StringUtil_S.getInstance().EMPTY_STRING
        End Try
        Return ""
    End Function
    

    Function decode:Int[](value:String)
        Try
            Local tokenizer_l:Tokenizer = New Tokenizer.jinit_Tokenizer(CommonSeps_S.getInstance().SPACE)
            Local vector:BasicArrayList = tokenizer_l.getTokensFromString(value, New BasicArrayListD.jinit_BasicArrayListD())
            Local size:Int = vector.size()
            Local decode:Int[] = New Int[size]
            Local byteOfData:String = ""
            If 1 Then
                Local index:Int = 0
                #jl2
                While index < size
                byteOfData = String(vector.objectArray[index])
                decode[index] = JByte_S.parseByte(byteOfData)
                    index :+ 1
                Wend
            End If
            Return decode
        Catch e:Exception
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            PreLogUtil_S.putSE(commonStrings_l.EXCEPTION_t, "DatabaseEncoder", "decode", e)
            Return NullUtil_S.getInstance().NULL_BYTE_ARRAY
        End Try
        Return Null
    End Function
End Type

