' Generated Code Do Not Modify
' package org.allbinary.logic.string.tokens
' juses StringUtil TsUtil Exception BasicArrayListD BasicArrayList StdUtil ABHashtable

Type Tokenizer Extends JObject
    Field sep_Tokenizer:String
    Field endSep_Tokenizer:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_Tokenizer()
        Self.endSep_Tokenizer = StringUtil_S.getInstance().EMPTY_STRING
    End Method
    

    Method jinit_Tokenizer:Tokenizer(sep:String)
        Self.jfields_Tokenizer()
        If TsUtil_S.getInstance().compareTo(sep, StringUtil_S.getInstance().EMPTY_STRING) = 0 Then
            Throw New Exception.jinit_Exception("Sep provided is not valid")
        End If
        Self.sep_Tokenizer = sep
        Return Self
    End Method
    

    Method setSep(sep:String)
        Self.sep_Tokenizer = sep
    End Method
    

    Method setEndSep(endSep:String)
        Self.endSep_Tokenizer = endSep
    End Method
    

    Method getInsideSep:BasicArrayList(string__l:String)
        Local tokenList:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
        Local index:Int = 0
        Local size:Int = (string__l).Length
        #jl1
        While index < size
            index = JR.indexOf(string__l, Self.sep_Tokenizer, index)
            If index <> -1 Then
                Local end_:Int = JR.indexOf(string__l, Self.endSep_Tokenizer, index + (Self.sep_Tokenizer).Length)
                If end_ <> -1 Then
                    Local jhaN70019:Int = index + (Self.sep_Tokenizer).Length; tokenList.add((string__l)[jhaN70019..end_ - ((Self.endSep_Tokenizer).Length - 1)])
                    index = end_ + (Self.endSep_Tokenizer).Length
                Else
                End If
            Else
                Exit jl1
            End If
        Wend
        Return tokenList
    End Method
    

    Method getTokensFromString:BasicArrayList(string__l:String, tokenVector:BasicArrayList)
        Local index:Int = 0
        Local end_:Int = 0
        #jl2
        While index < (string__l).Length
            end_ = JR.indexOf(string__l, Self.sep_Tokenizer, index)
            If end_ <> -1 Then
                tokenVector.add((string__l)[index..end_])
                index = end_ + (Self.sep_Tokenizer).Length
            Else
                tokenVector.add((string__l)[index..(string__l).Length])
                Exit jl2
            End If
        Wend
        Return tokenVector
    End Method
    

    Method getTokens:ABHashtable(stringVector:BasicArrayList)
        Local tokenHashtable:ABHashtable = StdUtil_S.getInstance().createHashtable()
        Local string__l:String = StringUtil_S.getInstance().EMPTY_STRING
        Local end_:Int = 0
        Local size:Int = stringVector.size()
        If 1 Then
            Local index:Int = 0
            #jl3
            While index < size
            string__l = String(stringVector.objectArray[index])
            end_ = JR.indexOf(string__l, Self.sep_Tokenizer)
            If end_ >= 0 Then
                Local jhaN71038:String = (string__l)[0..end_]; tokenHashtable.put(jhaN71038, (string__l)[end_ + 1..(string__l).Length])
            End If
                index :+ 1
            Wend
        End If
        Return tokenHashtable
    End Method
End Type

Type Tokenizer_S
    Global jinst:Tokenizer_S

    Function jc:Tokenizer_S()
        If jinst = Null Then
            jinst = New Tokenizer_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

